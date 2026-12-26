# freed

A memory usage display utility written in D, inspired by `free`.

Prints total, available, and used physical memory in MB:

```
total:     16384 MB
available:  8192 MB
used:       8192 MB
```

## Platforms

- Linux (reads `/proc/meminfo`)
- Windows (uses `GlobalMemoryStatusEx`)

Other platforms are not supported.

## Requirements

- A D compiler (`dmd`, `ldc2`, or `gdc`)
- [dub](https://code.dlang.org/download) (the D package manager)

## Build and run

```sh
dub run
```

Or build first, then run the executable:

```sh
dub build
./freed
```

On Windows, run `.\freed.exe` instead.

## License

MIT — see `dub.json`.
