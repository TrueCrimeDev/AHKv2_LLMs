The sleigh's sound desk is a patch bay. Every jack has a level, and a cable plugged into a jack makes it follow another jack. Holly has been re-patching it all night, rewiring jacks and plugging into sockets nobody labeled.

Your input starts with one line per jack: `jack NAME LO..HI LEVEL`, giving its range and its starting level. Commands follow, one per line.

- **Reading** an unplugged jack gives its own level. Reading a plugged jack gives whatever the jack at the other end of its cable reads.
- **Writing** a value to a plugged jack sends it down the cable. An unplugged jack stores it according to its mode. Only the jack that finally stores a value applies its mode.
- Every jack starts in `clamp` mode, which stores the value clamped to the jack's range. `wrap` mode wraps it into the range instead, so a jack with range 0..9 stores 12 as 2 and -1 as 9. `hold` mode ignores writes.
- `set A N` writes N to A.
- `add A N` reads A, adds N, and writes the result to A.
- `copy A B` reads B and writes that to A.
- `plug A B` runs a cable from A to B, replacing any cable A already had. The desk refuses a cable that would close a loop: if following cables from B ever reaches A, including when B is A, nothing happens.
- `pull A` removes A's cable. A reads its own stored level again, which nothing written while it was plugged has touched.
- `rewire A MODE` switches A to that mode. The mode belongs to the jack, so cables already plugged into A follow its new mode at once.
- Some plug commands write the far end with a tilde, as in `plug A ~B`. For now the tilde changes nothing.

Commands can also name a **ghost**, a jack that was never declared. A ghost reads as its hum: the sum of its letters' places in the alphabet, so `ivy` hums at 9 + 22 + 25 = 56. A cable can lead to a ghost. The first write to a ghost, directly or down a cable, makes it a real jack with range -100..100 in clamp mode, holding the value written. Plugging a ghost into something, or rewiring it, also makes it real first, with its hum as its level. Pulling a ghost does nothing.

```text
jack bell -10..20 5
jack glow 0..50 0
jack star -30..30 7
plug glow bell
add glow 30
plug bell ~star
set glow 12
rewire star wrap
add glow 25
plug star glow
copy glow frost
pull glow
plug glow ivy
add glow 3
rewire bell hold
pull bell
set bell 99
```

The `add glow 30` reads 5 through glow's cable and writes 35 back down it, and bell clamps it to 20. Once bell follows star, `set glow 12` stores 12 in star. After `rewire star wrap`, the next `add` sends 37 down the same cables, and star wraps it to -24. `plug star glow` is refused, because glow leads back to star. `copy glow frost` reads the ghost frost, which hums at 78, and star wraps that to 17. Then glow follows the ghost ivy, and `add glow 3` reads ivy's hum of 56 and writes 59 down the cable, which makes ivy a real jack. Last, bell is pulled and set to hold, so `set bell 99` is ignored. At the end bell, glow, star and ivy read 20, 59, 17 and 59. The ghost frost was only read, so it never became a jack.

**Part 1.** After every command has run, what is the sum of the readings of all the real jacks? For the example it is **155**.

**Alpha requirements.**

- The bay is one object, and every real jack is one of its properties, defined with `DefineProp`.
- A cable is a reference to the far jack's property, made when the cable is plugged and never updated. `rewire` replaces the jack's property, and cables that already lead there must follow the change by themselves.
- Ghosts come from the bay's `__Get`, and the first write to a ghost goes through the bay's `__Set`.
- Every write goes through `%ref%` or a ByRef parameter.
- The final sum walks the bay's own properties.

**Left for you to discover.** Whether a reference made before a `DefineProp` sees the new property, what `&bay.%name%` does when the jack's name is in a variable, whether `__Get` is ever called again once `__Set` has defined the property, and what `HasProp` says about a name that only `__Get` answers.

<!-- part2 -->

**Part 2.** The tilde marks a crossed cable, wired with its poles swapped. Reading through a crossed cable negates the reading, and writing through one negates the value before it goes on. A value that passes through several crossed cables is negated once for each. Everything else is unchanged: the jack that finally stores a value still applies its mode, after any negation.

In the example, bell's cable to star is crossed, so star sees every write from glow with its sign flipped. Star ends at -17 instead of 17, and the total is **121**.

What is the sum of the readings of all the real jacks with crossed cables?

**Alpha requirement.** A crossed cable is your own object with a `__Value` property that wraps the reference.
