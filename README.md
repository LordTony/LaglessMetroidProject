# Lagless Metroid Project

Inspired by the Metroid analysis videos done by Displaced Gamers:
* https://www.youtube.com/watch?v=3G6vkRz-_0I
* https://www.youtube.com/watch?v=1oCE-hYT3LY

Code based on the Metroid dissassembly archived by nmikstas:
* https://github.com/nmikstas/metroid-disassembly

The idea here is to attempt to take the Metroid lag as low as possible without adding more rom banks or changing the mapper chip.

## 12/06/2026 - Victory!

| All known lag has been removed from Metroid! | 
| --- |
| <img src="./Images/chefs_kiss.png" alt="I hopa she made lotsa spaghetti!" width="500px"/> |

All that is left is regression tests and stress tests as far as the main codebase is concerned
* Eat your heart out https://github.com/jslepicka/metroid-lag-fix !
  * Don't think I didn't see you there trying to snipe me at the last second!
    * I've been working on this for a whole year!
      * I'm not salty about it
        * You are!

## Original Problem Areas
* The main problem area is the map generation which causes 1 to 3 lag frame spikes while preparing the room
* General poor performance when there is lots of crap on the screen, pretty much what you would expect
* The "ChooseRoutine" call is used everywhere and costs about 65 cycles.
* Xminus16, YPlus16, Adiv8, Adiv16, Adiv32, Amul8, Amul16, and Amul32 eat up lots of cycles
* Collision detection code in general eats lots of cycles as well.
* Ridley is too big for Smash <sub>and 60FPS</sub> 

### Benchmark Status
The baseline benchmark is Samus standing still in the opening room with 2 of the spikey bois both alive and crawing on the walls.

  * Metroid finishes all work for the benchmark frames in **137 to 149** scanlines
  * Lagless Metroid finishes work in **42 to 60** scanlines
  * Lagless Metroid finishes work in **31% to 40%** of the scanlines standard NES Metroid takes
  * The limit might be something like **40** scanlines
    * **I have not been able to generate a lag frame today - 12/06/2026**

| Original Metroid Benchmark | Lagless Metroid Benchmark |
| --- | --- |
| ![Original Metorid](/Images/original_bench.gif) | ![Lagless Metroid](/Images/lagless_bench.gif) |

### Code Progress
* ChooseRoutine has been removed from Bank07 and is now only called from outside
* Math operations for +/- 4,8, and 16 have been reworked to use the identity table in Bank07.
  * It was only a once over, there are probably a few more here and there that either wouldn't save time, or need to be looked at more
* Unused code has been removed from Bank07 to make room for the identity table.
* Most code that can be inlined in Bank07 has been inlined. I would say I've probably done about 70% to 90% of the low hanging fruit
* Heavy loops have been at least partially unrolled wherever possible
* A huge win has been adjustments to the code to clear the Vram between frames.
  * Metroid always uses the first avaiable ram spot in order, so you don't have to keep blanking out RAM if you run into a spot that's already been blanked
    * This change alone saves about 5-8 scanlines
* The map generation code has had so many guard rails removed and it is still slow
  * It looks like sometimes we have prevented dropped frames though, so there are pseudo noticable improvements
* One function in the sound engine was heavily hammered and I think it ended up dropping like 18-22 scanlines from every frame
  * So far this was the biggest win of the project
  * I came back and continued to hammer the sound engine. It's the gift that keeps on giving
    * Probably around 25 scanlines worth of lag has been shaved off from the Sound Engine alone
* Realized months in that some of the easy wins are just from switching over to ZP
  * Replacing some 0300, and 0600 ram variables with ZP
* Timer2 was never actually used, but it wasted cycles counting down every frame
  * Bonus! Got another free ZP address out of that
* Getting rid of pointer math wherever I can by putting table entries at the same spots in Bank01-Bank05
  * Breaking up macro tables into hard locations is a good example of this kind of thing
  * Now I don't need a table that points to another table, but it costs precious wasted bytes
* 11/18/2026 - Spent a lot of time today hammering on the sound engine again. Shaved off another 3-5 scanlines!
  * I don't think it's possible to create lag frames anymore!

## Folder Structure

* Original_Source_Files - These are the original dissassembly source files that I haven't messed with. They are useful for reference.
* Ophis - The Ophis assembler. Looks like it is only the Windows exe. Mad respect for the linux boiz out there, but it looks like this one is for Windows only for now.
* Source_Files - This is where all of the optimization changes are being done.
* Flips - Contains flips.exe, used to create the BPS patches
* Images - Images to spice up the `README.md` file

## Source File Notes

* Metroid_Defines - All of the variable names and most of the shared address info aliases
* Header - NES header
* Bank00 - Intro/End Game
* Bank01 - Brinstar (Starting Zone)
* Bank02 - Norfair  (Lava Zone)
* Bank03 - Tourian  (Metroid Zone)
* Bank04 - Kraid Hideout
* Bank05 - Ridley Hideout
* Bank06 - Graphics
* Bank07 - Game Engine (This is where a bulk of the optimization would need to happen)
* Sound_Engine_Common_1 - The start of the sound engine code that is the same in Bank00 - Bank05
* Sound_Engine_Common_2 - This end of the sound engine code that is the same in Bank00 - Bank05

## Building the code

The original dissassembly built each of the banks 1 at a time and glued them all together to get the final rom.
In this project I have painstakingly reworked it to build with the following command from the project root folder:

```
./build
```
or
```
./build && ./mesen assembled_metroid.nes
```

For debugging I have a gravity hack that gives the high jump boots a much higher jump. It makes getting from A to B much easier. That is built like this

```
./build_debug && ./mesen assembled_metroid.nes
```

I don't want to risk catching any heat for providing the original NES roms here in this repo, but I am happy to provide links:

* iNes Header version - https://www.romspedia.com/roms/nintendo/metroid-original
* NES 2.0 Header version - https://www.planetemu.net/en/rom/nintendo-nintendo-entertainment-system/metroid-usa

```
[Metroid (USA) iNes]
  SHA1: ecf39ec5a33e6a6f832f03e8ffc61c5d53f4f90b

[Metroid (USA) NES 2.0]
  SHA1: 2080059bea4563ffff7535e6c0a0f3bc2f34b194
```

To create the patch files both roms must be at the base of the repo and they must be named `Metroid (USA) iNes` and `Metroid (USA) NES 2.0`. It's a little clunky for now, but I haven't thought of a better way to deal with that yet. Then run this command:

```
./build_patches_from_source.ps1
```

To apply the patches just be sure you know which one is which and run call flips directly.

```
./Flips/flips.exe --apply lagless_metroid_project_1.bps "Metroid (USA) iNes.nes" "Metroid (USA) Lagless iNes.nes" 

./Flips/flips.exe --apply lagless_metroid_project_2.bps "Metroid (USA) NES 2.0" "Metroid (USA) Lagless NES 2.0.nes" 
```

## General Notes
The labels in Bank07 are the source of truth. For areas of code that Bank07 needs to call that must be in a specific place in memory, I am using a .alias for those in Metroid_Defines.asm and then making sure to .advance to them in the various banks where they need to all be in the exact spot.

I am inlining as much code as I can because a JSR + RTS ends up being 12 extra cycles every time. This seems to be working.

There are a good number of code caves in bank Bank01 - Bank05. The thought its that some of the code from the original Famicom Disk system stuck around and isn't called anywhere. I am using some of those caves to move code out of Bank07 and free up bytes that can used to inline more code and maybe add some tables that might help for some of the math operations.

Using these sites a lot:
* http://www.6502.org/users/obelisk/6502/instructions.html
* https://www.nesdev.org/wiki/6502_assembly_optimisations
* https://hitmen.c02.at/files/docs/c64/NoMoreSecrets-NMOS6510UnintendedOpcodes-20162412.pdf

I want to create some tables for the common multiplication operations that happen. Like a mul / div table for 16, and 32 (8 is just 2 shifts and a table lookup would be slower). If I could find the bytes for it, I would also like to try adding an identity table for the XMinus16 and YPlus16 calls so that way I could add numbers with code that looks like this:

```
lda IdentityTable+16, X
tax
```

Now that I've gotten the identity table in, I can't help but wonder if those 256 + 32 bytes would be better spent just unrolling loops. Would need to do it and test it, and that might not be that simple of a change.

Update on the Identity table idea. I realized the illigal opcode "SBX" is faster and fewer bytes so perhaps that identity table isn't that useful.
In order for it to work properly, A needs to have all of the bits set that X has. In practice that means A should equal X or #$FF

```
; Subtract 16 from X
txa
sbx #$10

; Add 16 to X
txa
sbx #$F0
```

### Benchmarking
* The "Visualize Hotspots" lua script can be run and tweaked to find places in the code that are hit more often. It helped me get some big wins.
* BenchmarkNMI.lua shows how long it takes to reach NMI, min and max, over a second. This can be used to find painful spots

### TODOs (Non Bugs)
* Consider looking back at the HUD sprite code. It changes behavior a bit.
  * To Elaborate, the order in which sprites are drawn is now a bit different.

## Definite Bugs
* None!

## Maybe Fixed Aleady, Keep an Eye on it
* None!

## Maybe Bugs in the Original (Check vs Original Game Behavior)
* None!

## Pre Existing Bugs (or quirks; whatever. The original metroid sucks)
* Killing a metroid without a Missile Tank will crash or lock the game
  * This is only possible with NARPASS or hacks since you need missiles to kill metroids
* Shooting a door open while falling vertically past it and into another name table will move the closing door into a wall on the other name table
* Loading a room while too many sprites are being rendered (bullets + enemies + room transition) will hit the PPU cap and some background elements will have the wrong palette because it won't even try to load the palette data for them.
* Can't pick up items while blinking from taking damage, either from lava or from an being hit
* Pushing up against a door while facing right and shooting with the wave beam doesn't open the door.
  * If samus faces left and does the same thing to a door, the door will open without issue.
* Spinner explosions in Kraid's hideout use the wrong graphic
* The special door loads don't actually work at all
  * They are supposed to override the room specific doors, but the code runs first so they are the ones that get overriden instead
* The pipe enemies don't get initialized properly when the game first loads
  * The 3rd pipe enemy slot isn't cleared even though 1, 2, and 4 are.
  * Turns out it doesn't cause any noticable problems but it's still interesting
* Bank 05 Room #$0A - The enemies on the bottom of the screen get glitched up when they try to move to the bottom of the screen
* The 5 zones in the game are in memory (generally) as $10 = Brinstar, $11 = Norfair, $12 = Kraid, $13 = Tourian, $14 = Ridley. Sometimes, though, a password can set those to $00, $01, $02, $03, or $04. This is the root cause of two 2 bugs in Norfair. Taking an elevator will always result in loading the $10, $11, $12, $13, $14 version
  * If Norfair gets loaded in as $01 then the bombable tiles will regenerate as the wrong tile
  * If Norfair gets loaded in as $11 then the fire seahorse dragon things will now have projectiles that do not collide with platforms like they should.
* There is a 1 in 16 chance that when the game over "show password" routine is called it will update the RNG variables without updating the frame count. This causes them to be out of phase if you continue your game from that state. There is now a 1 in 4 chance that the fire seahorse dragon things in Norfair will not shoot any fireballs at all.