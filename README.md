# tigr_thread

Joinable native OS-thread handles for Tigr. This module uses the compiler's
real `mem.thread_create`/`mem.thread_join` primitives; it does not emulate
Python's `asyncio` or silently detach handles.

## Install

```sh
daomai install tigr_thread
```

## Quick start

```tigr
import mem
from tigr_thread import spawn, join

@callback("C")
def worker(arg: int) -> int:
    return 0

thread = spawn(callback_address(worker), 0)
join(thread)
```

## Thread groups

`ThreadGroup` starts workers one at a time and joins them together:

```tigr
from tigr_thread import ThreadGroup

group = ThreadGroup()
for i in range(4):
    group.start(callback_address(worker), 0)
group.join_all()
```

`len(group)` counts the threads not joined yet. The group has no size limit and
can be reused. `join_all()` (or `close()`) returns how many joins succeeded. On
Linux import it from `tigr_thread.linux`. `ThreadGroup` is on `main` and ships
with the next release; v0.2.1 does not have it.

Joining has no timeout, and destructors join too: a callback that never returns
hangs `join`, `join_all` and the drop of a `Thread` or `ThreadGroup`.

Every handle is joined explicitly; the destructor is a final leak guard, which
needs a compiler that runs `__del__` (tested with DaoMai 0.2.57; 0.2.37 does not). The
verified targets are Windows x64 and Linux x64. On Linux import
`tigr_thread.linux`; callbacks may share only raw memory accessed through
`mem.atomic_*`. Managed lists, dictionaries and classes must not be shared
between threads. macOS and Android remain unverified.

## Origin

Go sync.WaitGroup and Rust threadpool semantics as behavioral references; implementation uses Tigr primitives
