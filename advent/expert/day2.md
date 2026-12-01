The toy catalog is a family tree of kinds, and Juniper keeps moving branches around. Prices are formulas, and a formula is worked out for the toy being priced, the way a getter sees `this`. Some kinds will price anything at all.

Your input is a list of catalog changes, prices and checks, one per line:

- `kind NAME` starts a kind with no parent. `kind NAME from PARENT` starts a kind that inherits from PARENT.
- `KIND.prop = N` gives a kind a fixed value. `KIND.prop => FORMULA` gives it a formula. Either one replaces whatever that kind had under that name.
- `KIND.* => FORMULA` gives a kind a catch-all, replacing any it had. Inside a catch-all, the name `letters` is the number of letters in the name being asked for.
- `toy NAME KIND` makes a toy of that kind.
- `TOY.prop = N` gives one toy its own fixed value under that name.
- `rebase KIND PARENT` gives a kind a new parent. Its toys and the kinds below it see the change at once.
- `price TOY prop` reads that property of the toy and adds it to the total.
- `has TOY prop` adds 1 to the total if the toy has a value or formula under that name, on itself or on any of its kinds. Catch-alls don't count.

To read a property of a toy, use the toy's own value if it has one. Otherwise check the toy's kind, then that kind's parent, and so on, and use the first kind that has the name. A fixed value is the answer. A formula is worked out, and every name in it is read from the toy being priced by these same rules, not from the kind where the formula was found. If no kind has the name, the nearest kind with a catch-all, going up from the toy's kind, answers instead.

A formula is terms joined by ` + `, and each term is factors joined by ` * `. A factor is a number, a name, or `name ?? N`, which gives N when the name is found nowhere. A catch-all's answer counts as found. A name without `??` can always be found.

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
Gadget.* => letters * 2 + wheels
rebase Robot Gadget
price rex joy
price rex zip
has rex zip
Robot.cost => wheels + 1
price rex cost
has rex cost
```

The first price works out cost as 4 × 3 + 1 = 13, finds no sparkle anywhere and uses 5, so joy is 18. Once rex has its own paint, cost is 4 × 3 + 3 = 15. After the rebase, rex still can't find sparkle, but now Gadget's catch-all answers with 7 × 2 + 4 = 18, so joy is 15 + 18 = 33. The catch-all prices zip at 3 × 2 + 4 = 10, yet `has rex zip` adds nothing, because catch-alls don't count. The new formula makes cost 4 + 1 = 5, and `has rex cost` adds 1.

**Part 1.** What is the total? For the example it is 18 + 15 + 33 + 10 + 5 + 1 = **82**.

**Alpha requirements.**

- Make every kind a class at run time with `Class()`, and define every property with `DefineProp`, using a getter for each formula.
- A catch-all is a `__Get` defined on the kind's prototype with `DefineProp`.
- Make every toy an instance of its kind, and rebase by changing the base of the kind's prototype.
- Answer each price with a real property read on the toy, and each `has` with `HasProp`.
- A Map from names to kinds and toys is fine, but no Map may hold property values: those live on the objects.

**Left for you to discover.** What `this` is inside a getter that was found on a base prototype, which `__Get` AutoHotkey calls when several kinds on the chain have one, what `HasProp` says about a name that only `__Get` answers, and what happens when a catch-all asks for a name that only a catch-all can answer.

<!-- part2 -->

**Part 2.** The pricing elves have started taking shortcuts. The first time a formula or a catch-all is worked out for a toy, whether for a price or inside another formula, the result becomes that toy's own fixed value under that name. It stays put when kinds, parents, formulas or catch-alls change later. Fixed values found on kinds are never copied, and a later `TOY.prop = N` still replaces the stored value. A stored value belongs to the toy, so `has` finds it.

In the example, the first price stores cost = 13 and joy = 18 on rex, and later prices of cost and joy find them there. `price rex zip` stores zip = 10, so `has rex zip` now adds 1. The total is 18 + 13 + 18 + 10 + 1 + 13 + 1 = **74**.

What is the total with this caching?

**Alpha requirement.** The caching must come from the getter or `__Get` giving the toy its own value property with `DefineProp`, so that the toy stops reaching them.
