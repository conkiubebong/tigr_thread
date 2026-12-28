# Module map

## Capabilities

Distribution `tigr_thread` exposes `import tigr_thread`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Native joinable thread | `Thread`, `spawn`, `join` | Windows x64, Linux x64 |
| Join-all group over `Thread` | `ThreadGroup` | Windows x64, Linux x64 |

## Source ownership

The implementation is original Tigr glue over `mem.thread_create` and
`mem.thread_join`. The ownership contract follows join semantics from Go's
`sync.WaitGroup` and Rust's `JoinHandle`; no upstream source is copied.

## Dependencies

- `tigr_thread.linux` imports `mem` and uses glibc `pthread_create`/`pthread_join`.
