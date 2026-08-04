# Logix TEAMMATE Science Fair Microcomputer Trainer Firmware

The [Logix TEAMMATE](https://github.com/michaelkamprath/teammate-game-computer) is a semi-programmable electronic toy from 1978.  It's powered by a MOSTEK MK3870 8-bit microcontroller with a 2K ROM and 64 bytes of RAM.  Users provide input with a 20 button keypad, and it can display output on a 4x4 LED matrix and/or a 2-digit 7-segment display.  The machine also has a speaker that can be bit-banged by the microcontroller.  Depending on how you count them there are somewhere between 8 and 24 built-in programs / games.  Programmability is limited to entering data and then doing one of the following:

* Replaying it as patterns on the LED display
* Replaying it as notes on the speaker
* Interrogating it by value
   
This repository contains a replacement firmware for the TEAMMATE that implements a port of the programmable aspects of the [Science Fair Micro Computer Trainer](https://hackaday.io/project/194876-exploring-the-science-fair-microcomputer-trainer) (SFMT). To use it the MK3870 in the TEAMMATE must be replaced with the MK38P70 programmable equivalent, as detailed [here](https://youtube.com/QBq6Z2U4Ob8?si=LEDyyHXlrTJOYpBR&t=2425) by Michael Kamprath.  Alternatively, it's possible to replace the `mk1419n` ROM image file in the MAME teammate.zip driver with the one provided. 

The SFMT is a simple microcomputer trainer / electronics kit sold by Radio Shack from 1985-1988.  It's a cost reduced version of the earlier FX Mycon R-165 sold by Gakken from 1983.  The kit is based on a 4-bit TMS1100 microcontroller and features a 2K ROM.  Like the TEAMMATE, this ROM implements a number of "games", but it also includes an assembly-style language and monitor.  Because the TMS1100 is a Harvard machine, the SFMT prgramming language is executed by an interpreter, with user programs being stored in 80 nibbles of the TMS1100's 128 nibble RAM.  16 of the remaining nibbles are used for data storage and the final 16 nibbles provide work space for the interpreter.

The SFMT programming language contains 30 machine language instructions that interact with 8 registers or variables. The SFMT manual, which includes more than 90 example programs, can be found [here](http://www.polylith.com/~brendan/ClassicComputers/Tandy/image/MCT_28_260.pdf).

## Inputs

SFMT keys are mapped onto TEAMMATE equivalents as follows:

| TEAMMATE | SFMT |
| --- | --- |
| Hexadecimal keys | Hexadecimal keys |
| P1 | ADDRESS SET |
| P2 | INCREMENT |
| P3 | RESET |
| P4 | RUN |

## Outputs

The right hand seven segement display shows the SFMT hex output.

The first row and last column of LEDs show the binary output of the SFMT as shown below:

| Col1 | Col2 | Col3 | Col4 |
| --- | --- | --- | --- |
| 6 | 5 | 4 | 3 |
| NA | NA | NA | 2 |
| NA | NA | NA | 1 |
| NA | NA | NA | 0 |

All SFMT sound commands are supported.

## Entering programs

The SFMT provides a machine monitor to enter, inspect and modify programs, initial data and register values.

At any time the machine can be reset with `P3/RESET`.  This resets the program counter to 0, whilst retaining memory contents.

Typing a two digit hexadecimal address in the range 00-6f and pressing `P1/ADDRESS SET` sets the program counter to the specified address (shown in binary on the LEDs) and displays the contents of that address on the seven segment display in hex.  The memory map is as follows:

* 00-4f = 80 nibble program space
* 50-5f = 16 nibble data space (contents accessed by programs using the Y register)
* 60-6f = 16 nibble internal workspace

Although all addresses between 60 and 6f can be viewed, only the following addresses are used, and map to the SFMT's eight registers as follows:

* 66 - Z' register
* 67 - B' register
* 68 - Y' register
* 69 - A' register
* 6B - Z register
* 6C - B register
* 6E - Y register
* 6F - A register

To write a value to memory, type the required hex digit and press `P2/INCREMENT`. This stores the value, increments the program counter and shows the contents of the next address.

It is possible to advance through memory inspecting contents by repeatedly pressing `P2/INCREMENT`.

## Running programs

To run a program, ensure the start address is correct using `P1/ADDRESS SET`. Then choose a run mode (see below) and press `P4/RUN`.  The following run modes are supported:

* 0 - Run continuously
* 5 - Stepped execution with current PC value shown on LEDs
* 6 - Stepped execution with no address shown 

When in stepped modes 5 or 6, press `P2/INCREMENT` to single step instructions.

To save some typing, eight programs have been baked into the SFMT ROM.  Note that these are not the same built-in TMS1100 machine language programs documented in the SFMT manual.  Instead, they are SFMT interpreter programs that are "loaded" into the SFMT program space by choosing the relevant program number and pressing `P4/RUN`.  Having loaded the program, control is returned to the monitor.  The loaded program can then be executed by choosing the run mode and pressing `P4/RUN` as described above. The included programs are:

| Prog# | Game |
| --- | --- |
| 8 | Larson scanner - Simple Larson / Knight Rider / Cylon LED scanner (courtesy of Jason Jacques) |
| 9 | decle demo - Shameless self promotion |
| A | Synth / sequencer - Play musical tones using keys 1-E. 0 is a rest.  Up to 16 notes are recored in memory as they are played.  Pressing F will replay the recored notes repeatedly, like a simple 16-step sequencer. |
| B | Binary to hex test - Port of John Blankenbaker's program. Correctly press the hex representation of the binary value shown on the LEDs.  Uses self-modifying code, which is cool (courtesy of Jason Jacques) |
| C | Countdown timer - Program 80 from the SFMT manual.  Enter a start time in minutes, tens and single seconds at addresses 50, 51 and 52.  Running the program counts down to 0 in (roughly) the right time. |
| D | Reflex tester - Program 87.  Two player reflex game.  LED 3 blinks. When it is extinguished, race to press 0 or 3 first. Victories are shown on the other LEDs, first to 7 wins.  Go too early and your score is reset. |
| E | Simon - Simon Says game found by Jason Jacques.  Press any key to start.  A pattern will be shown in tones and hex numbers. Memorise and repeat back the pattern using the hex keys. |
| F | Rat Bashing - Program 100.  One of the LEDs blinks.  Press the key representing the LED (0-6) to bash it.  Note that although the manual states that random data has to be loaded between 50 and 5e this is done automatically by the program loader. |

## Building the Firmware

The firmware can be built using the [dasm macro assembler](https://dasm-assembler.github.io/) using the following command executed in the Source directory:

`dasm sfmt.asm -f3 -osfmt.bin`

## Assembling SFMT Programs

As far as possible, the full set of source (`.asm`) and object (`.hex`) code for the SFMT programs included has been provided in the `Programs` directory.  This includes all programs found in the SFMT manual (`sfmtXXX.asm`).  All `.hex` objects files can be keyed directly into the SFMT starting at address 0 and run.  A simple Python assembler `sfmtasm.py` for the programs is also included in the `Programs` directory.  This can be used as follows:

`python sfmtasm.py <source file> <object file>`


## Credits

* Michael Kamprath - [Inspiration and documentation of the TEAMMATE](https://github.com/michaelkamprath/teammate-game-computer)
* The numerous maintainers and contributors to the [dasm project](https://dasm-assembler.github.io/)
* Jason Jacques - SFMT programs, inspiration and competitive motivation
