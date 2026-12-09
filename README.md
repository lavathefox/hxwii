# wii-haxe

Experimental Haxe/Haxelib support for the Nintendo Wii, using hxcpp and devkitPPC (libogc).

## Requirements

- Haxe 4.3.2 and hxcpp 4.3.2 (`haxelib install hxcpp 4.3.2`), the versions need to match
- devkitPro with devkitPPC, libogc and wii-dev (`dkp-pacman -S wii-dev`)
- `DEVKITPRO` set to your install path (defaults to `/opt/devkitpro`)

## Install

```
haxelib git wii-haxe https://github.com/SEU_USUARIO/wii-haxe
haxelib run wii-haxe setup
haxelib run wii-haxe doctor
```

## Usage

```
haxelib run wii-haxe init MyGame
cd MyGame
haxelib run wii-haxe build
```

You get an `.elf` and a `.dol` in `bin/`, which run on the Homebrew Channel or in Dolphin.

## Using it in another repo

As a submodule:

```
git submodule add https://github.com/YOUR_USERNAME/wii-haxe wii-haxe
haxelib dev wii-haxe wii-haxe
```

Then add `-lib wii-haxe -D wii -D toolchain=wii` to your `.hxml`.

## Layout

- `haxelib.json`, `include.xml`: library definition and link flags
- `toolchain/wii-toolchain.xml`: hxcpp toolchain for powerpc-eabi
- `src/wii/`: Haxe API (`Wii`, `Button`) and the `haxelib run` entry point
- `native/`: C++ glue for libogc/wiiuse
- `template/`: starter project

## Limitations

Work in progress. hxcpp's runtime still needs some patching for big-endian PowerPC and libogc (no full sockets, threads or filesystem). Full OpenFL/Lime/HaxeFlixel projects won't build, this only covers plain Haxe on hxcpp.
