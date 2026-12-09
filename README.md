# wii-haxe

Suporte experimental de Haxe e Haxelib para Nintendo Wii via hxcpp e devkitPPC (libogc).

## Requisitos

- Haxe 4.3+ e hxcpp (`haxelib install hxcpp`)
- devkitPro com devkitPPC, libogc e wii-dev (`dkp-pacman -S wii-dev`)
- Variavel `DEVKITPRO` apontando para a instalacao (padrao `/opt/devkitpro`)

## Instalacao

```
haxelib git wii-haxe https://github.com/SEU_USUARIO/wii-haxe
haxelib run wii-haxe setup
haxelib run wii-haxe doctor
```

## Uso

```
haxelib run wii-haxe init MeuJogo
cd MeuJogo
haxelib run wii-haxe build
```

O resultado fica em `bin/` como `.elf` e `.dol`, pronto para o Homebrew Channel ou Dolphin.

## Usar no repositorio do mod

Como submodulo:

```
git submodule add https://github.com/SEU_USUARIO/wii-haxe wii-haxe
haxelib dev wii-haxe wii-haxe
```

Ou direto pelo `haxelib git` como acima, e adicione `-lib wii-haxe -D wii -D toolchain=wii` ao `.hxml` do projeto.

## Estrutura

- `haxelib.json`, `include.xml`: definicao da biblioteca e flags de link
- `toolchain/wii-toolchain.xml`: toolchain hxcpp para powerpc-eabi
- `src/wii/`: API Haxe (`Wii`, `Button`) e comando `haxelib run`
- `native/`: ponte C++ para libogc/wiiuse
- `template/`: projeto inicial

## Limitacoes

Experimental. O runtime do hxcpp ainda precisa de ajustes para PowerPC big-endian e libogc (sem sockets, threads e sistema de arquivos completos). Um build do Psych Engine inteiro (OpenFL/Lime/HaxeFlixel) nao e suportado; esta biblioteca cobre Haxe puro com hxcpp.
