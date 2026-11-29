The sleigh's firmware runs on a tiny machine with eight registers, `a` to `h`, which all start at 0. Santa wants to know what it works out before he trusts it with the route.

Your input is a program, one instruction per line:

- `set X Y` sets register X to Y.
- `add X Y`, `sub X Y` and `mul X Y` add Y to X, subtract Y from X, or multiply X by Y.
- `mod X Y` sets X to the remainder of X divided by Y.
- `jnz X Y` jumps Y lines, forward when Y is positive and back when it is negative, if X is not zero. Otherwise it goes on to the next line.

Y, and X in `jnz`, can be a register or a number. The program ends when it runs past its last line or jumps outside itself.

```text
set c 4
add h c
sub c 1
jnz c -2
mul h 10
jnz h 2
set h 0
```

Register c counts down from 4 while h adds it up to 10. Then h becomes 100, and `jnz h 2` jumps past the last line, so the program ends with **100** in h.

**Part 1.** Run your program. What is left in register h?

**Alpha requirements.** Compile each instruction once into a closure written as a function definition expression. Each closure does its work and returns the closure that runs next. A jump out of the program returns nothing, which in v2.1 mode is unset, and your run loop stops when it gets unset. Keep the registers in a struct with eight `Int64` fields.

**Left for you to discover.** Why closures made inside a loop can all end up seeing the loop's last values, and how a function definition expression can sit inside a `return`.

<!-- part2 -->

**Part 2.** The sleigh's real firmware starts with register `a` set to 1, and the rest at 0. Run that way, it would still be going next Christmas. Work out what the program computes, and find the answer another way.

What is left in register h when the program starts with `a` set to 1?
