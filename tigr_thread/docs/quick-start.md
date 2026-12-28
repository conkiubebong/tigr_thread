# Quick start

Use a top-level `@callback("C")` function with one integer argument and pass
its `callback_address` to `spawn`. Join every returned `Thread` before freeing
shared memory. `join` is idempotent, so cleanup paths may call it defensively.

For several workers use `ThreadGroup`: `start(entry, arg)` for each, then
`join_all()` before freeing shared memory. Joining has no timeout.
