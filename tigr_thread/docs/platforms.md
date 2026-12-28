# Platforms

`windows-x64` and `linux-x64` are verified. Linux uses the glibc pthread ABI
through `tigr_thread.linux`; callbacks may share only raw memory accessed
through `mem.atomic_*`. Managed Tigr objects are not safe to mutate from a
second thread. macOS and Android remain unverified.

On Linux use a native build (`daomai build`): `daomai run` interprets there and
stops at the `@extern` pthread calls. Both targets were tested with DaoMai 0.2.57.
