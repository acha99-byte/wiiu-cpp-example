# wiiu-cpp-example

a minimal wii u homebrew example written in cpp using [devkitppc](https://devkitpro.org/) and [wut](https://github.com/devkitpro/wut). builds both `.rpx` and `.wuhb` outputs (.elf for dbg)

## requirements

- [devkitpro](https://devkitpro.org/) with `wiiu-dev` (`devkitppc`, `wut`, `wut-tools`) installed at `/opt/devkitpro`
- `make`

## building

```bash
make
```

## clean (removing build artifacts)

```bash
make clean
```

## docker image
pull the prebuilt devkitpro wiiu cpp toolchain from ghcr (no login required)

```bash
docker pull ghcr.io/acha99-byte/wiiu-cpp-example:latest
```

to pin the exact linux/amd64 image digest shown on github packages:

```bash
docker pull ghcr.io/acha99-byte/wiiu-cpp-example:latest@sha256:f97cca81c09ce3a24ebb34cc3e0eb515a9d0490ae3c8be6f1d8e7f4960f17170
```

run with the repo mounted:

```bash
docker run --rm -v "$PWD:/work" -w /work ghcr.io/acha99-byte/wiiu-cpp-example:latest make
```
