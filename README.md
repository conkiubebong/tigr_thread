# tigr_thread

Deterministic OS-thread handles over Tigr mem.thread_create/join; Windows x64 first.

## Install

```sh
daomai install tigr_thread
```

## Import

```python
import tigr_thread
```

## Origin

Go sync.WaitGroup and Rust threadpool semantics as behavioral references; implementation uses Tigr primitives
