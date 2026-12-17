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

Every handle is joined explicitly; the destructor is a final leak guard. The
verified targets are Windows x64 and Linux x64. On Linux import
`tigr_thread.linux`; callbacks may share only raw memory accessed through
`mem.atomic_*`. Managed lists, dictionaries and classes must not be shared
between threads. macOS and Android remain unverified.

## Origin

Go sync.WaitGroup and Rust threadpool semantics as behavioral references; implementation uses Tigr primitives
