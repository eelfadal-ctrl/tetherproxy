# Contributing

Thanks for taking a look. This is a small utility and it is meant to stay small.

## Reporting a problem

Open an issue and include:

- what you expected and what happened instead,
- the exact proxy address shown in the window,
- whether the phone or router was sharing the proxy, and on which port,
- your Windows version and whether you used the x64 or x86 build.

If the app crashes or shows an error, a screenshot of the window is worth more than a description.

## Building

See `build.sh`. Two cross compilers are enough; no Windows machine is needed:

```sh
sudo apt install gcc-mingw-w64-x86-64 gcc-mingw-w64-i686 binutils-mingw-w64
./build.sh
```

## Pull requests

- Keep the program a single small Win32 binary with no runtime dependency. That constraint is the point.
- Do not add anything that phones home, collects telemetry, or writes outside `HKCU` and `%APPDATA%\TetherProxy`.
- Match the existing style: plain C, no external libraries beyond what Windows ships.
