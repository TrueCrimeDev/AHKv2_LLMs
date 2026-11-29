The sleigh's sound desk is a patch bay. Every jack has a level, and a cable plugged into a jack makes it follow another jack. Holly has been re-patching it all night.

Your input starts with one line per jack: `jack NAME LO..HI LEVEL`, giving its range and its starting level. Commands follow, one per line.

- **Reading** an unplugged jack gives its own level. Reading a plugged jack gives whatever the jack at the other end of its cable reads.
- **Writing** a value to a plugged jack sends it down the cable. An unplugged jack stores it, clamped to its own range. Only the jack that finally stores a value applies its range.
- `set A N` writes N to A.
- `add A N` reads A, adds N, and writes the result to A.
- `copy A B` reads B and writes that to A.
- `plug A B` runs a cable from A to B, replacing any cable A already had. The desk refuses a cable that would close a loop: if following cables from B ever reaches A, including when B is A, nothing happens.
- `pull A` removes A's cable. A reads its own stored level again, which nothing written while it was plugged has touched.
- Some plug commands write the far end with a tilde, as in `plug A ~B`. For now the tilde changes nothing.

```text
jack bell -10..20 5
jack glow 0..50 0
jack star -30..30 7
jack sled -5..5 1
plug glow bell
add glow 30
plug bell ~star
set glow 12
plug star glow
pull glow
copy sled star
add bell 4
```

The `add glow 30` reads 5 through glow's cable and writes 35 back down it, and bell stores it clamped to 20. Then glow and bell both lead to star, so `set glow 12` stores 12 in star. `plug star glow` is refused, because glow leads back to star. After `pull glow`, glow reads its own 0. Sled can only hold 5 of star's 12, and the last line raises star to 16. At the end bell, glow, star and sled read 16, 0, 16 and 5.

**Part 1.** After every command has run, what is the sum of all the jacks' readings? For the example it is **37**.

**Alpha requirements.** Make each jack an object with a `__Value` property, and do every read and write of a level through `%ref%` or a ByRef parameter. A cable must be a reference to the far jack made with `&`, not a name or index you look up later. Keep no table of who follows whom; each jack holds its own cable.

**Left for you to discover.** What `&jack.__Value` gives back, whether `%ref%` works on your own objects, and what a ByRef parameter does when it is handed an object instead of a variable.

<!-- part2 -->

**Part 2.** The tilde marks a crossed cable, wired with its poles swapped. Reading through a crossed cable negates the reading, and writing through one negates the value before it goes on. A value that passes through several crossed cables is negated once for each. Everything else is unchanged: the jack that finally stores a value still applies its range, after any negation.

In the example, bell's cable to star is crossed. `set glow 12` now stores -12 in star, sled clamps -12 to -5, and the last line lowers star to -16. At the end bell, glow, star and sled read 16, 0, -16 and -5, for a total of **-5**.

What is the sum of all the readings with crossed cables?

**Alpha requirement.** A crossed cable must be your own object with a `__Value` property that wraps the reference.
