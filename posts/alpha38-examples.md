# AutoHotkey v2.1-alpha.38: Five Scripts for Open Structures and Buffer Views

Alpha.38 (November 7, 2026) is a Struct and module release. A struct's layout is no longer fixed while it is being defined, `Struct.At` and `ObjCreateWithDataPtr` accept a `Buffer`, `ObjGetDataPtr` returns `unset` where it used to throw, pointer subclasses made with `Class(X.Ptr)` are constructed, and three module bugs are fixed.

These five scripts come from the [+Console fork](https://github.com/TrueCrimeDev/AutoHotkey), under [`examples/alpha38/`](https://github.com/TrueCrimeDev/AutoHotkey/tree/alpha/examples/alpha38). Each one prints what the engine does. The text above each script says what alpha.37 did with the same code.

**`Print` is a fork built-in**, not stock AutoHotkey. `Print("x = {}", x)` formats through `Format` and writes one line to stdout. On stock AutoHotkey add this line under `#Requires` and pipe through `| more`:

```ahk2
Print(fmt := "", args*) => FileAppend((args.Length ? Format(fmt, args*) : fmt) "`n", "*")
```

Script 3 also uses the fork's native `JSON` class.

---

## 1. Open structures

A struct's field offsets and total size are no longer calculated while it is being defined. The structure stays open until something needs its layout: an instance, a struct that embeds or extends it, `ObjGetDataSize` on its prototype, or its use as a `DllCall` or `CallbackCreate` type. After that it is closed and takes no new typed properties.

The script defines `Link`, which points back to `List`, before `List`, which embeds a `Link`. Alpha.37 rejected that order at class initialization with "Parameter #3 invalid." It then builds a struct from a table of fields, prints each property descriptor while the structure is open, closes it with `ObjGetDataSize`, and prints the descriptors again.

```ahk2
#Requires AutoHotkey v2.1-alpha.38

; --- 1. Structs that refer to each other, in either order ---------------------
; A list header embeds its first link, and every link points back to the list
; that owns it. Link is written first and names List before List exists.
struct Link {
    owner : List.Ptr
    value : Int32
}
struct List {
    head  : Link
    count : Int32
}
lst := List()
lst.head.value := 42
lst.count := 1
Print("List is {} bytes, Link is {}; head.value = {}", ObjGetDataSize(List.Prototype), ObjGetDataSize(Link.Prototype), lst.head.value)

; --- 2. Build a layout from data, inspect it, then close it -------------------
; Fields come from a table, as they would from a header parser or a schema.
; While the structure is open, GetOwnPropDesc reports only what was asked for:
; an Offset given by name stays a name, and Pack appears when it was set.
schema := [
    ["kind",   Int8,  {}],
    ["id",     Int32, {Pack: 1}],        ; packed right after kind
    ["tag",    Int16, {Offset: "kind"}], ; overlays kind
]
Record := Class(Struct)
for f in schema {
    desc := f[3].Clone()
    desc.Type := f[2]
    DefineProp(Record.Prototype, f[1], desc)
}
Describe(name) {
    d := Object.Prototype.GetOwnPropDesc.Call(Record.Prototype, name)
    return Format("{}: Offset={} Pack={}", name
        , d.HasOwnProp("Offset") ? d.Offset : "(not yet)", d.HasOwnProp("Pack") ? d.Pack : "-")
}
for f in schema
    Print("open    {}", Describe(f[1]))

; ObjGetDataSize closes the structure and returns the padded size: kind@0,
; id@1 (Pack 1), tag@0, and the Int16 aligns the whole record to 2 bytes.
Print("ObjGetDataSize(Record.Prototype) = {}", ObjGetDataSize(Record.Prototype))
for f in schema
    Print("closed  {}", Describe(f[1]))

; --- 3. The size includes trailing padding before any instance exists ---------
; Alpha.37 returned 5 here until the first instance was created, then 8.
struct Header {
    length : Int32
    flags  : Int8
}
Print("Header: ObjGetDataSize = {}, instance Size = {}", ObjGetDataSize(Header.Prototype), Header().Size)

; --- 4. Closed means closed --------------------------------------------------
; Both of these were accepted silently by alpha.37.
try DefineProp(Record.Prototype, "extra", {Type: Int8})
catch Error as e
    Print("adding a field after closing: {}", e.Message)
Draft := Class(Struct)
try DefineProp(Draft.Prototype, "x", {Type: Int32, Pack: 3})
catch Error as e
    Print("Pack: 3 (only 0, 1, 2, 4 or 8): {}", e.Message)
```

Output:

```text
List is 24 bytes, Link is 16; head.value = 42
open    kind: Offset=(not yet) Pack=-
open    id: Offset=(not yet) Pack=1
open    tag: Offset=kind Pack=-
ObjGetDataSize(Record.Prototype) = 6
closed  kind: Offset=0 Pack=-
closed  id: Offset=1 Pack=1
closed  tag: Offset=0 Pack=-
Header: ObjGetDataSize = 8, instance Size = 8
adding a field after closing: Cannot add typed property.
Pack: 3 (only 0, 1, 2, 4 or 8): Parameter #3 invalid.
```

Source: [`01_open_structures.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha38/01_open_structures.ahk)

---

## 2. Struct views on a `Buffer`

`StructClass.At` and `ObjCreateWithDataPtr` accept any object with a `Ptr` property in place of a raw address, and the view keeps that object alive. `At` also accepts addresses below 65536, which Win32 uses for resource IDs.

The script reads the first 4 KB of the running engine's `.exe` into a `Buffer` and reads the DOS and PE headers through struct views. `MakeCounter` returns an `Int32` view of a `Buffer` that exists only inside the function. `UInt16.At(32516)` is `IDI_INFORMATION` for `LoadIconW`.

Before alpha.38, `At(buf)` threw "Parameter #1 of Struct.At is invalid.", `ObjCreateWithDataPtr(cls, buf)` treated the Buffer object itself as the address and exited with code 11 on the first read, and `At(32516)` was rejected.

```ahk2
#Requires AutoHotkey v2.1-alpha.38

; --- 1. Parse a binary header straight out of a Buffer -----------------------
; The first 4 KB of the running engine's .exe hold its DOS and PE headers.
struct IMAGE_DOS_HEADER {
    e_magic  : UInt16
    _unused  : UInt16[29]
    e_lfanew : Int32           ; file offset of the "PE\0\0" signature
}
struct IMAGE_FILE_HEADER {
    Machine          : UInt16
    NumberOfSections : UInt16
    TimeDateStamp    : UInt32
}
buf := Buffer(4096)
f := FileOpen(A_AhkPath, "r"), f.RawRead(buf), f.Close()

dos := IMAGE_DOS_HEADER.At(buf)                  ; a view of buf, no copy
sig := StrGet(buf.Ptr + dos.e_lfanew, 4, "CP0")
pe := IMAGE_FILE_HEADER.At(buf.Ptr + dos.e_lfanew + 4)
machines := Map(0x14C, "x86", 0x8664, "x64", 0xAA64, "ARM64")
Print("{}: magic {:X}, signature {}, machine {} ({:X}), {} sections"
    , A_AhkPath, dos.e_magic, sig, machines.Get(pe.Machine, "?"), pe.Machine, pe.NumberOfSections)

; --- 2. The view keeps its Buffer alive --------------------------------------
; The Buffer below exists only inside the function. The returned view holds a
; reference to it, so reading after the function returns is safe.
MakeCounter(start) {
    local b := Buffer(4, 0)
    NumPut("Int", start, b)
    return Int32.At(b)
}
c := MakeCounter(100)
c.__Value += 1
Print("counter backed by a function-local Buffer: {}", c.__Value)

; --- 3. An ordinary class over existing memory -------------------------------
; ObjCreateWithDataPtr skips __New and field initializers and maps the typed
; properties onto the Buffer, so methods and properties work on raw data.
class Pair {
    a : Int32
    b : Int32
    Sum => this.a + this.b
}
pairs := Buffer(16, 0)
NumPut("Int", 3, "Int", 4, "Int", 10, "Int", 20, pairs)
first := ObjCreateWithDataPtr(Pair, pairs)
second := ObjCreateWithDataPtr(Pair, {Ptr: pairs.Ptr + 8})   ; any object with Ptr
Print("pairs in one Buffer: {} and {}", first.Sum, second.Sum)

; --- 4. Small addresses: resource IDs ----------------------------------------
; IDI_INFORMATION is MAKEINTRESOURCE(32516): a pointer-typed parameter that
; carries a number. UInt16.At(32516) builds that "pointer" without reading it.
IDI_INFORMATION := UInt16.At(32516)
hIcon := DllCall("LoadIconW", "Ptr", 0, UInt16.Ptr, IDI_INFORMATION, "Ptr")
Print("LoadIconW(NULL, IDI_INFORMATION) returned a handle: {}", hIcon != 0)
nothing := Int32.At(0)
Print("Int32.At(0) is a null view (Ptr = {}); only reading a field would fault", nothing.Ptr)

; --- 5. Something without Ptr is still an error ------------------------------
try IMAGE_DOS_HEADER.At({})
catch Error as e
    Print("At({{}}): {}", e.Message)
```

Output (the path will differ):

```text
<engine folder>\AutoHotkey64.exe: magic 5A4D, signature PE, machine x64 (8664), 7 sections
counter backed by a function-local Buffer: 101
pairs in one Buffer: 7 and 30
LoadIconW(NULL, IDI_INFORMATION) returned a handle: 1
Int32.At(0) is a null view (Ptr = 0); only reading a field would fault
At({}): This value of type "Object" has no property named "Ptr".
```

Source: [`02_struct_views_on_buffers.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha38/02_struct_views_on_buffers.ahk)

---

## 3. `ObjGetDataPtr` returns `unset`

For an object without structured data (`{}`, `[]`, `Map()`, a `Buffer`, a prototype), `ObjGetDataPtr` returns `unset`. Before alpha.38 each of those threw `Error` "Failed". A non-object still throws `TypeError`.

That makes the function a test as well as an accessor. `AddressOf` handles structs, Buffers and plain numbers in one line with `??`. `Dump` prints typed objects as bytes and everything else as JSON.

```ahk2
#Requires AutoHotkey v2.1-alpha.38

struct POINT {
    x : Int32
    y : Int32
}
class Sample {          ; an ordinary class with typed fields
    id    : Int32
    score : Float64
    label := "sample"   ; an ordinary property, not part of the data
}

; --- 1. One "address of" helper for every kind of argument ---------------------
; Struct instances and typed-field objects give their data pointer, anything
; with a Ptr property (Buffer) gives that, and a number is already an address.
AddressOf(v) {
    if !IsObject(v)
        return v
    return ObjGetDataPtr(v) ?? v.Ptr
}
pt := POINT(3, 4)
buf := Buffer(8, 0)
Print("POINT {}, Buffer {}, number {}", AddressOf(pt) = pt.Ptr, AddressOf(buf) = buf.Ptr, AddressOf(1234))

; --- 2. Branch on whether an object carries raw data -------------------------
; A dumper that prints typed objects as bytes and everything else as JSON.
Dump(v) {
    if IsSet(ObjGetDataPtr(v)) {
        p := ObjGetDataPtr(v), n := ObjGetDataSize(v), hex := ""
        loop n
            hex .= Format("{:02X} ", NumGet(p, A_Index - 1, "UChar"))
        return Type(v) " bytes: " RTrim(hex)
    }
    return Type(v) " json: " JSON.Stringify(v)
}
s := Sample()
s.id := 7, s.score := 0.5
for v in [pt, s, {name: "plain"}, [1, 2, 3], Map("k", "v")]
    Print(Dump(v))

; --- 3. A default instead of an error ----------------------------------------
Print("ObjGetDataPtr({{}}) ?? 0 = {}", ObjGetDataPtr({}) ?? 0)

; --- 4. A non-object is still a programming error ----------------------------
try ObjGetDataPtr(42)
catch TypeError as e
    Print("ObjGetDataPtr(42): {}", e.Message)
```

Output:

```text
POINT 1, Buffer 1, number 1234
POINT bytes: 03 00 00 00 04 00 00 00
Sample bytes: 07 00 00 00 00 00 00 00 00 00 00 00 00 00 E0 3F
Object json: {"name":"plain"}
Array json: [1,2,3]
Map json: {"k":"v"}
ObjGetDataPtr({}) ?? 0 = 0
ObjGetDataPtr(42): Parameter #1 of ObjGetDataPtr requires an Object, but received an Integer.
```

Source: [`03_objgetdataptr_unset.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha38/03_objgetdataptr_unset.ahk)

---

## 4. Pointer types with their own `__Value`

A pointer class created with `Class(X.Ptr)` can define its own `__Value`, and a struct field of that type reads through it. The script uses this for string-pointer field types: the field holds an address and reading it returns the string.

`PWSTR` and `PSTR` are built by one function. `WKSTA_INFO_100` from `NetWkstaGetInfo` has two `PWSTR` fields, and the C runtime's `lconv` has `PSTR` fields. Before alpha.38 the subclass was never constructed, so reading the field returned the pointed-to `UInt16` instance and the custom `__Value` never ran.

`class Y extends X.Ptr` is still rejected with "Invalid base class.", so the subclass has to be made with `Class(X.Ptr)`.

```ahk2
#Requires AutoHotkey v2.1-alpha.38

; --- 1. Two string-pointer types ---------------------------------------------
; Inside __Value, this.Ptr is the address of the field itself, so the string's
; address is the pointer-sized value stored there. A null pointer reads as "".
StringPointer(elementClass, encoding) {
    cls := Class(elementClass.Ptr)
    DefineProp(cls.Prototype, "__Value", {Get: (this) => (p := NumGet(this.Ptr, "Ptr")) ? StrGet(p, encoding) : ""})
    return cls
}
PWSTR := StringPointer(UInt16, "UTF-16")   ; wchar_t*
PSTR  := StringPointer(UInt8, "CP0")       ; char* in the ANSI code page

; --- 2. A Win32 struct with LPWSTR fields ------------------------------------
; NetWkstaGetInfo level 100 allocates a WKSTA_INFO_100 and returns its address.
struct WKSTA_INFO_100 {
    platform_id  : UInt32
    computername : PWSTR
    langroup     : PWSTR
    ver_major    : UInt32
    ver_minor    : UInt32
}
if !DllCall("netapi32\NetWkstaGetInfo", "Ptr", 0, "UInt", 100, "Ptr*", &p := 0, "UInt") {
    info := WKSTA_INFO_100.At(p)
    Print("computer {} in {}, Windows {}.{}  (A_ComputerName agrees: {})"
        , info.computername, info.langroup, info.ver_major, info.ver_minor, info.computername = A_ComputerName)
    DllCall("netapi32\NetApiBufferFree", "Ptr", p)
}

; --- 3. A C runtime struct with char* fields ---------------------------------
; localeconv() returns a pointer to the C runtime's static struct lconv.
struct lconv {
    decimal_point     : PSTR
    thousands_sep     : PSTR
    grouping          : PSTR
    int_curr_symbol   : PSTR
    currency_symbol   : PSTR
}
lc := lconv.At(DllCall("msvcrt\localeconv", "Ptr"))
Print('C locale: decimal point "{}", thousands separator "{}", currency "{}"'
    , lc.decimal_point, lc.thousands_sep, lc.currency_symbol)

; --- 4. Writing the field takes a view of the string ---------------------------
; The getter is custom; the setter is still the pointer class's own, which
; takes an instance of the target class. UInt16.At(buffer) (02) is one: the
; field stores its address and keeps it, and the Buffer, alive. Reading goes
; back through PWSTR's __Value.
struct NamedValue {
    name  : PWSTR
    value : Int32
}
text := Buffer(StrPut("width", "UTF-16") * 2)
StrPut("width", text, "UTF-16")
nv := NamedValue()
nv.name := UInt16.At(text)
nv.value := 640
Print("{} = {}", nv.name, nv.value)
Print("an empty field reads as {}", NamedValue().name = "" ? "an empty string" : "something else")
```

Output (the computer name and workgroup will differ):

```text
computer <name> in WORKGROUP, Windows 10.0  (A_ComputerName agrees: 1)
C locale: decimal point ".", thousands separator "", currency ""
width = 640
an empty field reads as an empty string
```

Source: [`04_custom_pointer_types.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha38/04_custom_pointer_types.ahk)

---

## 5. Three module fixes

Modules run at startup in reverse order of creation. The body of a module written later in the file runs first, and its first reference to an earlier module runs that module at that point. Alpha.38 fixes three cases:

| Code | Alpha.38 | Alpha.37 |
| :-- | :-- | :-- |
| `v := imported` at load time | runs the imported module first | "This global variable has not been assigned a value." |
| a module run early from inside a function | runs with an empty `A_ThisFunc` | `A_ThisFunc` was the calling function |
| `#Import M {*}` inside a function | wins over a global wildcard import in either order | a later global `#Import` shadowed it |

```ahk2
#Requires AutoHotkey v2.1-alpha.38

; --- Config: a setting another module reads at load time ----------------------
#Module Config
global Level := "debug"

; --- Theme: read only from inside a function -----------------------------------
#Module Theme
Print("[Theme runs; A_ThisFunc = '" A_ThisFunc "']")
global Accent := "teal"

; --- Plain and Fancy: two formatters exporting the same name ------------------
#Module Plain
Banner(text) => "-- " text " --"

#Module Fancy
Banner(text) => "== " StrUpper(text) " =="

; --- Log: runs before Config, because it was created after it -----------------
#Module Log
#Import Config {Level}
#Import Theme {Accent}

; 1. A direct assignment from an imported variable. Config has not run yet,
;    so this line runs it first. Alpha.38 handles this form like any other
;    read; alpha.37 threw because the module had not run.
startLevel := Level
Print("Log: level captured at load = " startLevel)

; 2. Theme's first reference is inside a function, so Theme runs early from
;    there, but in its own context: the line it prints shows an empty
;    A_ThisFunc. Alpha.37 printed 'AccentName'.
AccentName() => Accent
Print("Log: accent = " AccentName())

; --- The main script --------------------------------------------------------
#Module __Main

; 3. Scoped wildcard imports. Report() imports Fancy for itself; the global
;    #Import of Plain comes later in the file. Inside Report, Fancy's Banner
;    wins; everywhere else Plain's does.
Report(title) {
    #Import Fancy {*}
    return Banner(title)
}
#Import Plain {*}

Print(Report("report"))
Print(Banner("everywhere else"))
```

Output:

```text
Log: level captured at load = debug
[Theme runs; A_ThisFunc = '']
Log: accent = teal
== REPORT ==
-- everywhere else --
```

Source: [`05_module_fixes.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/alpha38/05_module_fixes.ahk)

---

## Things worth knowing

- **A struct class's prototype has no `GetOwnPropDesc` method.** Call `Object.Prototype.GetOwnPropDesc.Call(Proto, name)` instead, as script 1 does. The function form `DefineProp(Proto, ...)` works on any prototype.
- **`DefineProp`'s parameter numbers differ by form.** An invalid descriptor is "Parameter #2 invalid." from `obj.DefineProp(name, desc)` and "Parameter #3 invalid." from `DefineProp(obj, name, desc)`.
- **Inside a pointer class's `__Value`, `this.Ptr` is the field's address.** The pointer value is `NumGet(this.Ptr, "Ptr")`.
- **A pointer field is assigned an instance of its target class.** Assigning a `Buffer` to a `UInt16.Ptr` field throws "Expected an UInt16 but got a Buffer." `UInt16.At(buffer)` is such an instance, and it keeps the Buffer alive.
- **Variable names are case-insensitive, and so is a class name.** A variable `nv` next to a struct `NV` is the same name. At file scope that is a load error. Inside a function the variable silently refers to the class.

---

## Running them

Every script has `#Requires AutoHotkey v2.1-alpha.38`. On alpha.37 the `#Requires` line stops each one before it runs.

```powershell
# +Console fork
.\bin\AutoHotkey64Console.exe examples\alpha38\01_open_structures.ahk

# stock AutoHotkey v2.1-alpha.38 or later (GUI exe), with the Print line added
AutoHotkey64.exe 01_open_structures.ahk | more
```

Script 3 needs the fork because of `JSON.Stringify`. The other four use no fork built-in besides `Print`. They were run on the fork only.

## Other examples added with this post

The same commit copies the rest of the fork's alpha examples into this site's [`examples/`](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/examples) folder:

| Path | Contents |
| :-- | :-- |
| [`alpha21/`](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/examples/alpha21) | Six scripts on the `!~=` operator and the first module system: `#Module`, `#Import` from a file, selective imports, lazy initialization, file scoping |
| [`alpha22/`](https://github.com/TrueCrimeDev/AHKv2_LLMs/tree/main/examples/alpha22) | Six scripts: `Type(unset)`, `IsSet` on expressions, `DefineProp` with types, struct basics, exported function calls, bug fixes |
| [`Alpha29_Example.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/Alpha29_Example.ahk), [`Alpha30_Example.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/Alpha30_Example.ahk), [`Alpha31_Example.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/Alpha31_Example.ahk) | One file per release that walks through every change in it |
| [`v2.1-alpha-features.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/v2.1-alpha-features.ahk) | One script covering features from alpha.1 through alpha.26, grouped by category |
| [`combined_alpha22_23.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/combined_alpha22_23.ahk) | Structs and numeric type classes used together |
| [`struct_arrays_demo.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/struct_arrays_demo.ahk), [`struct_at_showcase.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/struct_at_showcase.ahk), [`typed_dllcall_demo.ahk`](https://github.com/TrueCrimeDev/AHKv2_LLMs/blob/main/examples/typed_dllcall_demo.ahk) | Typed arrays, `Struct.At` views, and type classes in `DllCall` next to the `Buffer` and `NumGet` code they replace |

`Alpha22_Example.ahk` through `Alpha26_Example.ahk` and `Alpha_Tricks.ahk` were already here. They are replaced with the fork's current versions, because the April copies used the `i32`-style type strings that alpha.30 removed and no longer ran.

All of them load and exit 0 on `2.1-alpha.40+Console`. The `alpha21` scripts show their results with `MsgBox`. `struct_arrays_demo.ahk` and `typed_dllcall_demo.ahk` print nothing: their results are in the comments.

*Scripts from the +Console fork's `examples/alpha38`. Output is from `2.1-alpha.40+Console`. The alpha.37 behaviour is taken from the fork's [release notes](https://github.com/TrueCrimeDev/AutoHotkey/blob/alpha/docs/alpha/v2.1-alpha.38.md).*
