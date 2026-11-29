The workshop's status wall is a grid of lamps, and Hazel paints it with rectangles. Each command names a rectangle and how to combine it with what is already lit. The wall starts dark.

Every line of your input is `OP LEFT TOP RIGHT BOTTOM`. A rectangle includes its left column and top row, and stops just before its right column and bottom row, the way Windows draws rectangles. `add 1 1 7 4` covers columns 1 to 6 of rows 1 to 3, which is 18 lamps.

- `add` lights every lamp in the rectangle.
- `cut` turns off every lamp in the rectangle.
- `flip` switches every lamp in the rectangle.
- `keep` turns off every lamp outside the rectangle.

```text
add 1 1 7 4
add 5 3 11 7
cut 3 2 6 6
flip 8 0 10 9
keep 0 1 11 8
```

After these five commands the wall looks like this, with `#` for a lit lamp. The top-left corner is column 0, row 0.

```text
...........
.######.##.
.##...#.##.
.##...##..#
......##..#
......##..#
.....###..#
........##.
...........
```

**Part 1.** How many lamps are lit at the end? For the example it is **30**.

**Alpha requirements.** Keep the wall as a Windows region. For each command, build its rectangle as a `RECT` struct, turn it into a region with `CreateRectRgnIndirect`, and apply it with one `CombineRgn` call. Read the wall back with `GetRegionData`, into an `RGNDATAHEADER` struct followed by a `RECT[]` array that you reach with `At()`. Use no `NumGet` or `NumPut`, and keep no grid of your own.

**Left for you to discover.** Which `CombineRgn` mode matches each command, how a struct goes into a `DllCall`, and the order a region keeps its rectangles in.

<!-- part2 -->

**Part 2.** Hazel wants to know how broken up the wall gets. A piece is a group of lit lamps joined side to side. Lamps that only touch at a corner belong to different pieces.

Count the pieces after every command and add the counts up. In the example the counts are 1, 1, 1, 4 and 4. The `flip` leaves three new pieces on the right, and the top one meets the main shape only at a corner, so it counts on its own. The total is **11**.

What is the sum of the piece counts over all the commands?
