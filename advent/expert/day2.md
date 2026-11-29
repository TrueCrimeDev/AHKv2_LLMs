The toy catalog is a family tree of kinds, and Juniper keeps moving branches around. Prices are formulas, and a formula is worked out for the toy being priced, the way a getter sees `this`.

Your input is a list of catalog changes and prices, one per line:

- `kind NAME` starts a kind with no parent. `kind NAME from PARENT` starts a kind that inherits from PARENT.
- `KIND.prop = N` gives a kind a fixed value. `KIND.prop => FORMULA` gives it a formula. Either one replaces whatever that kind had under that name.
- `toy NAME KIND` makes a toy of that kind.
- `TOY.prop = N` gives one toy its own fixed value under that name.
- `rebase KIND PARENT` gives a kind a new parent. Its toys and the kinds below it see the change at once.
- `price TOY prop` reads that property of the toy and adds it to the total.

To read a property of a toy, use the toy's own value if it has one. Otherwise check the toy's kind, then that kind's parent, and so on, and use the first kind that has the name. A fixed value is the answer. A formula is worked out, and every name in it is read from the toy being priced by these same rules, not from the kind where the formula was found.

A formula is terms joined by ` + `, and each term is factors joined by ` * `. A factor is a number, a name, or `name ?? N`, which gives N when the name is found nowhere. A name without `??` can always be found.

```text
kind Toy
Toy.wheels = 2
Toy.paint = 1
kind Robot from Toy
Robot.wheels = 4
Robot.cost => wheels * 3 + paint
Robot.joy => cost + sparkle ?? 5
toy rex Robot
price rex joy
rex.paint = 3
price rex cost
kind Gadget from Toy
Gadget.sparkle = 2
rebase Robot Gadget
price rex joy
Robot.cost => wheels + 1
price rex cost
```

The first price works out cost as 4 × 3 + 1 = 13, finds no sparkle anywhere and uses 5, so joy is 18. Once rex has its own paint, cost is 4 × 3 + 3 = 15. After the rebase, rex finds sparkle on Gadget, so joy is 15 + 2 = 17. The new formula makes cost 4 + 1 = 5.

**Part 1.** What is the total of all the prices? For the example it is 18 + 15 + 17 + 5 = **55**.

**Alpha requirements.** Make every kind a class at run time with `Class()`. Define every property with `DefineProp`, using a getter for each formula. Make every toy an instance of its kind, rebase by changing the base of the kind's prototype, and answer each price with a real property read on the toy. A Map from names to kinds and toys is fine, but no Map may hold property values: those live on the objects.

**Left for you to discover.** What `this` is inside a getter that was found on a base prototype, how a getter reads a property whose name is in a variable, and what happens when you assign to a property that only has a getter.

<!-- part2 -->

**Part 2.** The pricing elves have started taking shortcuts. The first time a formula is worked out for a toy, whether for a price or inside another formula, the result becomes that toy's own fixed value under that name. It stays put when kinds, parents or formulas change later. Fixed values found on kinds are never copied, and a later `TOY.prop = N` still replaces the stored value.

In the example, the first price stores cost = 13 and joy = 18 on rex. Every later price finds them on rex itself, so the total is 18 + 13 + 18 + 13 = **62**.

What is the total of all the prices with this caching?

**Alpha requirement.** The caching must come from the getter giving the toy its own value property with `DefineProp`, so that the toy stops reaching the getter.
