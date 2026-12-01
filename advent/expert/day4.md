The sleigh's firmware is a shelf of modules. Each module works out its settings at start-up by reading settings from other modules, and some of them read each other. Rowan wants to know what the shelf settles on.

Your input is an `.ahk` file. Its top section imports every module and lists them in a Map named `Shelf`. Module `Clock` has a function `Tick()` that counts up from 1. Every other module has three global variables, set in this order: `Boot := Clock.Tick()`, then `Hum`, then `Glow`. `Hum` and `Glow` read other modules' `Hum` and `Glow` through imported names, each with a `??` fallback.

These are alpha.39's rules for starting modules, which the elves call booting:

1. A module boots by running its lines from top to bottom. `Boot` records when it started.
2. Left to itself, AutoHotkey boots the modules from the bottom of the file up. The top section boots last and reads nothing.
3. When a module reads a variable from a module that hasn't started booting, that module boots right away, all the way through, and the first module then carries on with the value.
4. When a module reads a variable from a module that has started but hasn't set that variable yet, the value is unset, and the `??` fallback is used instead.
5. A module that has started booting never boots again.

Expressions are worked out from left to right. `Mod(x, 1009)` is the remainder of x divided by 1009.

```ahk2
#Import Ash
#Import Birch
#Import Cedar
#Import Dogwood
global Shelf := Map("Ash", Ash, "Birch", Birch, "Cedar", Cedar, "Dogwood", Dogwood)

#Module Clock
Tick() {
    static n := 0
    return ++n
}

#Module Ash
#Import Clock
#Import Birch {Hum as BirchHum}
#Import Cedar {Glow as CedarGlow}
global Boot := Clock.Tick()
global Hum := Mod((BirchHum ?? 3) + 2, 1009)
global Glow := Mod(Hum + (CedarGlow ?? 1) * 2, 1009)

#Module Birch
#Import Clock
#Import Ash {Hum as AshHum}
global Boot := Clock.Tick()
global Hum := Mod((AshHum ?? 7) + 1, 1009)
global Glow := Mod(Hum * 3, 1009)

#Module Cedar
#Import Clock
#Import Ash {Hum as AshHum, Glow as AshGlow}
global Boot := Clock.Tick()
global Hum := Mod((AshHum ?? 4) + 10, 1009)
global Glow := Mod(Hum + (AshGlow ?? 6), 1009)

#Module Dogwood
#Import Clock
#Import Birch {Glow as BirchGlow}
global Boot := Clock.Tick()
global Hum := Mod(2, 1009)
global Glow := Mod((BirchGlow ?? 9) + Hum, 1009)
```

Dogwood is last in the file, so it boots first, with Boot 1. Its `Glow` reads Birch's `Glow`, so Birch boots with Boot 2. Birch's `Hum` reads Ash's `Hum`, so Ash boots with Boot 3. Ash reads Birch's `Hum`, but Birch has started and hasn't set it yet, so Ash uses 3 and sets its `Hum` to 5. Ash's `Glow` reads Cedar's `Glow`, so Cedar boots with Boot 4. Cedar sets `Hum` to 15 and `Glow` to 15 + 6 = 21, because Ash's `Glow` isn't set yet. Back in Ash, `Glow` is 5 + 21 × 2 = 47. Birch finishes with `Hum` 6 and `Glow` 18, and Dogwood with `Glow` 20.

The shelf's score adds up Boot × Glow over every module except Clock: 1 × 20 + 2 × 18 + 3 × 47 + 4 × 21 = **281**.

**Part 1.** What is the score when AutoHotkey boots the shelf by itself?

**Alpha requirements.** Do not edit, copy, parse or transcribe the input file. Load it with `#Import`, and read every `Boot` and `Glow` from the modules themselves.

**Left for you to discover.** How to reach every module without naming each one, and when the bodies run compared with your own code.

<!-- part2 -->

**Part 2.** Rowan wants the shelf booted in alphabetical order. Before anything else, the first module alphabetically boots, then the first one that hasn't started yet, and so on. Reads still boot modules on the way, as before.

In the example, Ash boots first and reads Birch's `Hum`, which boots Birch while Ash's `Hum` is still unset. Birch uses 7 and ends with `Hum` 8 and `Glow` 24, Ash then boots Cedar, and Dogwood comes last. The score is 1 × 62 + 2 × 24 + 3 × 26 + 4 × 26 = **292**.

What is the score with alphabetical booting?

**Alpha requirement.** AutoHotkey itself must boot the modules in this order. Working the rules out in your own code doesn't count.

**Left for you to discover.** How to get your own code running before any module in the input boots, why that takes a fresh run, and why reading `Cedar.Glow` through the module object can behave differently from reading an imported name while Cedar is still booting.
