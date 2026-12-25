# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `flightdeck2.rom` (65,536 bytes, sha1 `3eee7c72362522c27866d4367a8cf1e22932db32`):

    make comprueba    # the sha256 of the dump
    make              # the listing, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and an MSX BIOS)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes | 65,536 |
| of them, code | 18,404 |
| and data, with a name | 47,132 |
| unidentified bytes | 0 |
| instructions | 9,358 |
| commented instructions | 4,775 (51.0%) |
| routines and labels | 944 |

Fewer than half of the comments, some 1,950, are written by hand. The rest are placed by a program of ours that says which variable or routine each instruction touches.

**159,423 screens** of the complete game, painted from the ROM and compared with the cartridge running: 0 bytes differ. Everything is measured on our emulator, at 60 Hz, not on an MSX.

## How it fits

The cartridge takes up all 64 KB the processor can see, so it cannot be in view as a whole: it would cover the BIOS and the RAM.

- **0x4000 to 0xBFFF**: always there. The program, the background and the pictures.
- **0xC000 to 0xF2FF**: copied whole to RAM at start-up, to the same address. It is program, tables and variables at once.
- **0x0000 to 0x3FFF**: maps, paintings and voices. It is brought in for a moment, read, and the BIOS comes back.

## The voices, by hand

The MSX has no way to play a recording. The program raises and lowers the volume of one channel by hand, and each byte says how long each stretch lasts, in steps of 14 microseconds.

## The memory

| | |
|---|---|
| 0x5C32 | the voice |
| 0x4B45 | the clock, in the interrupt |
| 0x6858 | the enemy fighter |
| 0x7175 | the take-off |
| 0x78A1 | the landing |
