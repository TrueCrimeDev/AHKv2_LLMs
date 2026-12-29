# Verified claims

Generated from ledger.json. 279 verified, 115 novel.

| Id | Category | Source | v2.0 failure | Claim |
| :-- | :-- | :-- | :-- | :-- |
| 001 | struct | posts/alpha22-structs.md | load | The struct keyword defines a class with typed fields laid out in memory. |
| 002 | struct | posts/alpha27-one-allocation.md | load | A struct field typed as another struct is embedded inline at a computed offset. |
| 003 | struct | posts/alpha23-numeric-types.md | runtime | Indexing a numeric class with a count creates a typed array class with Length, Size and negative indexing. |
| 004 | struct | examples/alpha27/01_nested_struct_layout.ahk | load | Indexing a struct class with a count creates a contiguous array of that struct. |
| 005 | struct | wiki/ahk2-wiki.md | load | A struct can extend another struct, and the derived fields follow the base fields in memory. |
| 006 | struct | posts/alpha37-examples.md | load | Calling a struct class with arguments fills its fields in declaration order. |
| 007 | error | posts/alpha37-examples.md | load | A struct constructor throws when the argument count does not match the field count. |
| 008 | struct | posts/alpha34-unions-enumerable-numput.md | load | A union block inside a struct overlays its members at a single offset. |
| 009 | struct | posts/alpha28-unset-mode.md | load | StructClass.At returns a view over existing memory, and writes through the view reach that memory. |
| 010 | struct | fork docs/alpha/v2.1-alpha.38.md | load | StructClass.At accepts a Buffer object in place of an address. |
| 011 | struct | fork docs/alpha/v2.1-alpha.38.md | load | StructClass.At accepts an address below 65536 and returns a view without dereferencing it. |
| 012 | struct | fork docs/alpha/v2.1-alpha.38.md | load | Two structs can reference each other regardless of definition order because layouts stay open until first use. |
| 013 | builtin | fork docs/alpha/v2.1-alpha.38.md | load | ObjGetDataSize on a struct prototype returns the padded size before any instance exists. |
| 014 | error | fork docs/alpha/v2.1-alpha.38.md | load | Adding a typed property to a struct after an instance exists throws "Cannot add typed property." |
| 015 | struct | posts/alpha37-examples.md | load | A struct body can hold methods and computed properties, and its __New can forward field values to super.__New. |
| 016 | struct | examples/alpha28/03_struct_prototype_and_views.ahk | load | Struct instances report their struct name from Type and satisfy "is Struct". |
| 017 | builtin | posts/alpha37-examples.md | runtime | A numeric class instance holds a value in __Value and DllCall accepts it by value with the class as its type. |
| 018 | builtin | posts/alpha37-examples.md | load | DllCall passes a struct by value when the struct class is given as the parameter type. |
| 019 | builtin | posts/alpha30-void-and-removals.md | load | A DllCall with the "Void" return type yields no value. |
| 020 | builtin | posts/alpha30-void-and-removals.md | runtime | CallbackCreate accepts an array signature of parameter classes ending in a "Void" return type. |
| 021 | changed-behavior | posts/alpha28-unset-mode.md | assert | In v2.1 mode a function that falls off its end returns no value, so assigning the call throws UnsetError. |
| 022 | changed-behavior | posts/alpha28-unset-mode.md | assert | In v2.1 mode a bare return yields no value instead of an empty string. |
| 023 | changed-behavior | posts/alpha28-unset-mode.md | assert | Concatenating the result of a call that returns no value throws UnsetError in v2.1 mode. |
| 024 | changed-behavior | posts/alpha28-unset-mode.md | assert | In v2.1 mode a built-in with nothing to report, such as FileAppend, returns no value instead of an empty string. |
| 026 | changed-behavior | examples/alpha31/04_unset_semantics.ahk | assert | In v2.1 mode RegExMatch leaves its output variable unset when nothing matches. |
| 027 | syntax | posts/alpha28-unset-mode.md | load | The ?? operator accepts a function call on its left side. |
| 028 | syntax | examples/alpha28/02_unset_item_error.ahk | load | The ?? operator accepts an array item on its left side and supplies the fallback for an empty slot. |
| 029 | syntax | posts/alpha28-unset-mode.md | load | The ?? operator accepts a Map item on its left side and supplies the fallback for a missing key. |
| 030 | unset | posts/alpha29-unset-semantics.md | load | A maybe-variable inside an arithmetic expression makes the whole expression yield no value. |
| 031 | syntax | posts/alpha30-void-and-removals.md | load | Calling a parenthesised maybe-variable skips the call and yields no value when the variable is unset. |
| 032 | syntax | posts/alpha30-void-and-removals.md | load | Indexing a parenthesised maybe-variable yields no value when the variable is unset. |
| 033 | syntax | examples/alpha30/02_maybe_call_index.ahk | load | The ?. operator combines with a dynamic property name and yields no value when the object is unset. |
| 034 | builtin | posts/alpha37-examples.md | load | IsSet accepts a function call and reports whether the call returned a value. |
| 035 | builtin | novel | load | IsSet accepts array and Map item access and returns 0 for an empty slot or a missing key without throwing. |
| 036 | unset | posts/alpha37-examples.md | load | A property defined as "=> unset" reads as having no value, which IsSet detects. |
| 037 | syntax | examples/alpha34/01_enumerable_props.ahk | load | A dynamic property access with a maybe-variable name yields no value when the name is unset. |
| 038 | syntax | advent/alpha/day3.md | load | The ??= operator works on properties and Map items, assigning only when the target has no value. |
| 040 | changed-behavior | posts/alpha35-strict-keys-search-path.md | assert | Using a Float as a Map key throws TypeError. |
| 042 | changed-behavior | posts/alpha35-strict-keys-search-path.md | assert | Indexing an Array with the Float 1.0 throws TypeError. |
| 043 | builtin | fork docs/alpha/v2.1-alpha.38.md | load | ObjGetDataPtr returns no value for an object without structured data. |
| 044 | struct | novel | load | A struct instance is not an Object and has no DefineProp method. |
| 045 | error | novel | load | Struct instances have no Clone method, so calling it throws MethodError. |
| 046 | builtin | novel | load | Props on a struct instance enumerates Ptr and Size before the typed fields. |
| 047 | error | novel | runtime | A typed array cannot be used in a for loop and throws TypeError "Value not enumerable." |
| 048 | struct | novel | runtime | Storing an out-of-range integer in a narrow typed element wraps silently instead of throwing. |
| 049 | error | novel | load | Assigning a struct instance to a nested struct field throws an error instead of copying. |
| 050 | struct | fork docs/alpha/v2.1-alpha.38.md | load | A struct view made with At from a Buffer keeps that Buffer alive after the creating function returns. |
| 051 | struct | novel | load | A struct body can declare static variables and methods alongside its typed fields. |
| 052 | error | posts/alpha28-unset-mode.md | load | Replacing a struct class's Prototype throws "Property is read-only." |
| 053 | error | posts/alpha36-data-views.md | load | A struct instance refuses new own properties with PropertyError. |
| 054 | struct | posts/alpha36-data-views.md | load | An ordinary class can declare typed properties, which gives instances a data block while they still accept own properties. |
| 055 | builtin | posts/alpha36-data-views.md | load | ObjCreateWithDataPtr makes an instance of a typed class whose fields read existing memory. |
| 056 | builtin | posts/alpha36-data-views.md | load | ObjCreateWithDataPtr runs neither __Init nor __New for the instance it creates. |
| 057 | builtin | posts/alpha34-unions-enumerable-numput.md | runtime | NumPut and NumGet accept numeric classes in place of type strings. |
| 058 | builtin | posts/alpha34-unions-enumerable-numput.md | runtime | A property defined with Enumerable false is skipped by the Props method but still listed by OwnProps. |
| 060 | builtin | posts/alpha31-modules-export-everything.md | runtime | The Props function enumerates an object's properties as name and value pairs. |
| 061 | struct | advent/alpha/day1.md | load | The #StructPack directive sets the packing for the struct definitions that follow it. |
| 062 | struct | advent/alpha/day5.md | runtime | Class(name, Struct) creates a struct class at run time, and DefineProp adds typed fields to it. |
| 063 | struct | posts/alpha24-callbacks-unions.md | load | DefineProp with Type and Offset overlays a typed field on existing struct bytes. |
| 064 | error | fork docs/alpha/v2.1-alpha.38.md | load | DefineProp rejects a Pack value other than 0, 1, 2, 4 or 8 with ValueError. |
| 065 | struct | examples/alpha30/03_typed_structs.ahk | load | A struct field can be a fixed-size typed array stored inline. |
| 066 | module | posts/alpha31-modules-export-everything.md | load | #Module defines a named module in the same file, and #Import binds it as a Module object whose functions are called through it. |
| 067 | module | examples/alpha33/02_module_ref.ahk | load | A module's global variable can be read and assigned through the module object, and module functions see the new value. |
| 068 | module | posts/alpha31-modules-export-everything.md | load | A class defined in a module is constructed through the module object and works with the is operator. |
| 069 | module | posts/alpha31-modules-export-everything.md | load | #Import Module {*} brings the module's functions and variables into scope without the export keyword. |
| 070 | module | posts/alpha31-modules-export-everything.md | load | A wildcard import skips names that begin with an underscore, which stay reachable through the module object. |
| 071 | module | posts/alpha31-modules-export-everything.md | load | #Import Module {Name as Alias} binds an imported name under a different local name. |
| 072 | module | posts/alpha31-modules-export-everything.md | load | #Import Export re-exports another module's names so importers of the facade can use them. |
| 073 | module | posts/alpha31-modules-export-everything.md | load | Names a module imports without Export are not passed on to modules that wildcard-import it. |
| 074 | module | posts/alpha33-module-imports-refs.md | load | #Import inside a function body scopes the imported names to that function. |
| 075 | module | posts/alpha33-module-imports-refs.md | load | &Module.Var produces a reference to a module variable that ByRef parameters and dereferences can write through. |
| 076 | module | posts/alpha31-modules-export-everything.md | load | Functions defined under #Module AHK are visible in every module without an import. |
| 077 | module | posts/alpha31-modules-export-everything.md | load | A module's functions do not see the main script's globals, and the main script does not see the module's globals. |
| 078 | module | novel | load | Assigning to a variable imported by name writes to the module's own variable. |
| 079 | error | novel | load | Assigning an undefined name through a module object throws PropertyError instead of creating a variable. |
| 080 | module | novel | load | A Module object is not an Object, Props enumerates nothing from it and HasProp is false, yet dynamic member access by name works. |
| 081 | module | fork docs/alpha/v2.1-alpha.20.md | load | A second #Module section with the same name reopens the module and adds to it. |
| 082 | module | advent/alpha/day4.md | load | Two modules can define functions with the same name without a conflict. |
| 083 | module | fork docs/alpha/v2.1-alpha.38.md | load | A function's own wildcard import takes precedence over a global wildcard import of the same name. |
| 084 | syntax | posts/alpha22-structs.md | load | The !~= operator is true when the left string does not match the regular expression on the right. |
| 085 | builtin | posts/alpha22-structs.md | runtime | Type returns "unset" for an omitted optional parameter passed with the maybe operator. |
| 087 | changed-behavior | fork docs/alpha/v2.1-alpha.29.md | assert | A fat-arrow function that tail-calls a function returning no value also returns no value. |
| 089 | struct | wiki/ahk2-wiki.md | load | Each struct class has an automatic Ptr class, and a derived struct's Ptr class inherits from its base struct's Ptr class. |
| 090 | syntax | advent/expert/intro.md | load | The & operator accepts a property access and yields a reference that writes back to the property. |
| 091 | syntax | advent/alpha/day3.md | load | The ??= operator assigns to a variable only when it has no value. |
| 092 | syntax | posts/alpha-tricks.md | load | An anonymous function with a block body can be written as an expression and assigned to a variable. |
| 093 | syntax | novel | load | A named function definition used as an expression both yields the function and defines the name. |
| 094 | syntax | posts/alpha-tricks.md | load | A block-bodied anonymous function can be passed directly as a call argument. |
| 095 | syntax | fork docs/alpha/v2.1-alpha.39.md | load | A function definition expression is allowed in the single-statement body of an if. |
| 096 | struct | novel | load | A struct can define __Enum, which makes its instances usable in a for loop. |
| 097 | struct | novel | load | A struct can define __Item so that indexing an instance reads and writes its own memory. |
| 098 | struct | examples/alpha27/02_struct_lifecycle.ahk | load | A struct's __Delete runs when its last reference is released. |
| 099 | struct | novel | load | Comparing two struct instances with = tests identity, so instances with equal contents compare unequal. |
| 100 | error | novel | load | A struct instance has no ToString, so String() throws MethodError and concatenation throws TypeError. |
| 101 | struct | novel | load | A struct instance works as a Map key and is matched by identity, not by contents. |
| 102 | error | novel | runtime | A typed array throws IndexError for index 0 and for indexes beyond its length in either direction. |
| 103 | error | novel | runtime | A typed array's Length cannot be assigned and throws "Property is read-only." |
| 104 | struct | novel | runtime | Indexing a typed array class again creates a two-dimensional array class whose outer length is the last count. |
| 105 | error | novel | assert | A typed array class cannot have zero elements, and asking for one throws ValueError. |
| 106 | struct | novel | runtime | Asking for the same typed array class twice returns the same class object, whose prototype derives from Struct.Array. |
| 107 | struct | novel | runtime | A Float32 element keeps only single precision, so 0.1 reads back as 0.10000000149011612. |
| 108 | struct | novel | runtime | A UInt32 element assigned -1 reads back as 4294967295, while Int32 assigned 2147483648 reads back negative. |
| 109 | struct | novel | load | A typed integer field accepts a numeric string and converts it, but throws TypeError for a non-numeric string. |
| 110 | struct | novel | load | Assigning a Float to a typed integer field truncates toward zero. |
| 111 | error | novel | load | Assigning unset to a typed field throws TypeError instead of clearing it. |
| 112 | struct | novel | load | A Float32 or Float64 field returns a Float even when an Integer was stored. |
| 113 | struct | novel | load | A typed struct field can carry a default initializer. |
| 115 | struct | novel | load | A derived struct can override a base struct's method and call the original through super. |
| 116 | struct | novel | load | A struct property with a setter can validate values before storing them in a typed backing field. |
| 117 | struct | novel | load | A typed property in an ordinary class can carry an initializer next to untyped instance variables. |
| 118 | builtin | posts/alpha37-examples.md | runtime | A boxed Int32 passed with the Int32.Ptr parameter type receives a DllCall output value in __Value. |
| 119 | builtin | novel | load | DllCall returns a struct instance when a struct class is given as the return type. |
| 120 | builtin | novel | runtime | DllCall accepts a numeric class as the return type and returns a plain Integer. |
| 121 | struct | posts/alpha37-examples.md | runtime | Struct.At on the Struct base class returns a zero-size anchor view at the given address. |
| 122 | struct | posts/alpha27-one-allocation.md | load | A nested struct field returned from a function stays valid after the parent variable is gone. |
| 125 | builtin | posts/alpha24-callbacks-unions.md | runtime | A typed CallbackCreate signature whose last entry is a numeric class returns that value to the native caller. |
| 126 | builtin | novel | runtime | A typed array can be sorted in place by msvcrt qsort using a cdecl callback with a typed signature. |
| 127 | builtin | novel | load | Passing two struct instances as Ptr arguments to RtlMoveMemory copies one into the other, giving an independent copy. |
| 128 | struct | novel | runtime | A typed array view made with At over StrPtr reads a string's UTF-16 code units in place. |
| 129 | struct | fork docs/alpha/v2.1-alpha.38.md | runtime | A numeric class view made with At reads and writes the underlying memory through __Value. |
| 130 | struct | novel | runtime | A numeric class constructor accepts an initial value. |
| 131 | error | novel | assert | A typed array class constructor does not accept element values and throws "Invalid number of parameters." |
| 132 | error | novel | load | A struct with nested struct fields cannot be built from struct arguments or from flattened values. |
| 133 | struct | novel | load | An instance of a struct with no fields has Size 0 and a Ptr of 0. |
| 134 | error | novel | load | A struct class has no static Size property, so the size must come from an instance or ObjGetDataSize. |
| 136 | struct | advent/alpha/intro.md | load | Struct fields are aligned to their own size and the struct is padded to its largest alignment. |
| 137 | unset | novel | load | A pointer-typed struct field that holds null reads as no value. |
| 138 | struct | advent/alpha/day2.md | load | A struct can hold a pointer to its own type, which allows walking a linked list through typed fields. |
| 139 | changed-behavior | posts/alpha28-unset-mode.md | assert | Using a call that returns no value as an if condition throws UnsetError in v2.1 mode. |
| 141 | changed-behavior | novel | assert | Passing a call that returns no value to an optional parameter throws UnsetError instead of leaving the parameter omitted. |
| 142 | changed-behavior | novel | assert | Storing a no-value call result in a Map item throws UnsetError and leaves the existing value in place. |
| 147 | syntax | examples/alpha31/05_struct_and_property_fixes.ahk | runtime | An object with a __Value property can be passed where a ByRef parameter is expected, and assignments go through __Value. |
| 148 | syntax | examples/alpha31/05_struct_and_property_fixes.ahk | runtime | Dereferencing an object that has a __Value property with percent signs reads and writes through that property. |
| 151 | syntax | posts/alpha33-module-imports-refs.md | load | A trailing maybe operator on a missing property yields no value instead of throwing PropertyError. |
| 153 | builtin | novel | runtime | Props on a class instance lists own value properties and inherited dynamic properties but not methods. |
| 155 | builtin | novel | load | A typed callback can receive a struct by value when the struct class appears in its signature. |
| 156 | builtin | novel | load | A typed callback whose signature names StructClass.Ptr receives a struct view of the pointed-to memory. |
| 158 | struct | novel | load | Class(name, StructClass) derives a struct at run time that inherits the fields, accepts more typed fields and widens the constructor. |
| 159 | struct | novel | runtime | Class(name, Int32) creates a numeric subclass at run time whose instances keep the 4-byte layout. |
| 162 | builtin | novel | load | ObjSetDataPtr repoints a typed-class view at different memory, while calling it on a struct instance fails. |
| 164 | builtin | fork docs/alpha/v2.1-alpha.24.md | load | GetOwnPropDesc on a typed property returns a descriptor whose Type is the numeric class. |
| 165 | syntax | examples/alpha30/02_maybe_call_index.ahk | load | The ?. operator on an unset variable short-circuits the whole member chain that follows it. |
| 166 | changed-behavior | examples/alpha29/03_builtins_unset.ahk | assert | Array.Pop on an empty trailing slot returns no value in v2.1 mode. |
| 167 | changed-behavior | examples/alpha29/03_builtins_unset.ahk | assert | ObjGetBase returns no value at the top of the prototype chain. |
| 170 | syntax | novel | load | A maybe operator on a missing property lets a following member access short-circuit to no value. |
| 172 | syntax | novel | load | The unset keyword can be an operand, so Type(unset) is "unset" and unset ?? x yields x. |
| 173 | builtin | fork docs/alpha/v2.1-alpha.26.md | load | DllCall accepts unset for a struct-typed parameter and passes a default instance. |
| 174 | changed-behavior | examples/alpha29/02_unset_returns.ahk | assert | A function that has a return expression but falls off its end returns no value in v2.1 mode. |
| 175 | builtin | examples/Alpha25_Example.ahk | assert | The ahk_opt criterion sets window search options for a single call, so "ahk_opt Hidden" finds a hidden window. |
| 176 | builtin | posts/alpha37-examples.md | load | IsSet accepts a property access and reports whether the property yields a value. |
| 177 | builtin | posts/alpha37-examples.md | runtime | DllCall accepts unset for a Str argument and passes a null pointer. |
| 178 | builtin | posts/alpha37-examples.md | runtime | DllCall accepts unset for a pointer-to-number argument such as UInt* and passes null for an output the caller does not want. |
| 179 | error | posts/alpha37-examples.md | load | Calling a property that yields no value throws UnsetError. |
| 181 | struct | posts/alpha34-unions-enumerable-numput.md | load | A union block can overlay a typed array on a scalar so the same bytes are read either way. |
| 182 | struct | posts/alpha34-unions-enumerable-numput.md | load | A union block can hold nested structs, and the union takes the size and alignment of its largest member. |
| 185 | unset | examples/alpha30/04_small_fixes.ahk | assert | String() of an object whose ToString returns nothing yields no value. |
| 187 | error | examples/alpha27/03_base_is_fixed.ahk | load | Assigning a struct prototype as the Base of an ordinary object throws ValueError. |
| 190 | error | examples/alpha33/03_struct_guards.ahk | load | ObjSetCapacity on a struct instance throws TypeError and leaves the struct intact. |
| 191 | error | examples/alpha33/03_struct_guards.ahk | load | Indexing a property that yields no value throws UnsetError. |
| 192 | struct | examples/alpha31/05_struct_and_property_fixes.ahk | load | A struct field can be an inline array of another struct, and a view over a buffer writes through it. |
| 193 | struct | posts/alpha28-unset-mode.md | load | A fieldless struct with computed properties can wrap a window handle through At. |
| 195 | builtin | novel | runtime | Props on an Array lists Capacity and Length and does not list the elements. |
| 201 | builtin | novel | runtime | A typed array instance can be passed to DllCall as a Ptr argument and read back as the filled output buffer. |
| 202 | builtin | posts/alpha30-void-and-removals.md | load | A struct instance can be passed directly where DllCall expects a Ptr and the callee fills its fields. |
| 209 | module | novel | load | A name imported under an alias is the same function object as the module member. |
| 210 | module | novel | load | A variable imported with a wildcard is a live binding, so a change made inside the module is seen by the importer. |
| 211 | module | novel | load | A module can import names from the main script with #Import __Main. |
| 212 | error | novel | load | An IntPtr field does not accept a Buffer object in place of an address and throws TypeError. |
| 214 | builtin | novel | load | Two struct instances can be compared by content with msvcrt memcmp by passing them as Ptr arguments. |
| 215 | builtin | novel | load | A struct's bytes can be checksummed in place by passing the instance to ntdll RtlComputeCrc32. |
| 216 | builtin | novel | load | A struct instance can be reset in place by passing it to RtlZeroMemory as a Ptr argument. |
| 217 | struct | novel | runtime | A typed array view made with At at an offset pointer acts as a slice that writes into the original array. |
| 218 | struct | novel | runtime | A view of a different element type over the same memory reinterprets the bytes, exposing a float's bit pattern. |
| 219 | struct | novel | load | A struct view can be laid over a typed array's memory so its fields alias the array elements. |
| 220 | struct | novel | load | A UInt16 array field works as an inline fixed-size string that StrPut fills and StrGet reads from the array object. |
| 222 | builtin | novel | load | A typed callback can return a struct by value when a struct class is the last entry of its signature. |
| 223 | builtin | wiki/ahk2-wiki.md | runtime | A typed callback signature can use Float64 for parameters and the return value. |
| 224 | changed-behavior | novel | assert | Map.Get without a default returns no value for a missing key instead of throwing UnsetItemError. |
| 225 | changed-behavior | examples/alpha29/03_builtins_unset.ahk | assert | GetMethod returns no value for a missing method instead of throwing MethodError. |
| 226 | changed-behavior | examples/alpha29/03_builtins_unset.ahk | assert | GetOwnPropDesc returns no value for a missing property instead of throwing PropertyError. |
| 227 | module | novel | load | A struct defined inside a module is constructed through the module object and keeps its own type name. |
| 228 | module | novel | load | A struct field can name its type through a module object or an imported alias of a struct from another module. |
| 229 | struct | novel | load | A class that extends a class with typed properties appends its own typed properties to the inherited data block. |
| 230 | struct | novel | load | An instance of an ordinary class with typed properties has no Ptr or Size property, so its address comes from ObjGetDataPtr. |
| 231 | struct | novel | runtime | A class created with Class(name, Object) gains a data block when DefineProp adds a typed property to its prototype. |
| 232 | error | novel | assert | DefineProp refuses to add a typed property to an existing plain object and throws "Cannot add typed property." |
| 233 | module | novel | load | IsSet on a missing module member returns 0, while reading that member throws PropertyError. |
| 235 | struct | novel | load | Typed struct fields can be read and written through dynamic property names. |
| 236 | struct | novel | load | The & operator on a typed struct field yields a reference that a ByRef parameter can write through. |
| 248 | struct | wiki/ahk2-wiki.md | load | DefineProp accepts another field's name as Offset and overlays the new typed field at that field's position. |
| 250 | builtin | fork docs/alpha/v2.1-alpha.38.md | load | ObjCreateWithDataPtr accepts a Buffer object in place of an address. |
| 251 | error | fork docs/alpha/v2.1-alpha.38.md | load | ObjCreateWithDataPtr throws PropertyError when given an object that has no Ptr property. |
| 262 | syntax | novel | load | A block-bodied anonymous function can be called immediately where it is defined. |
| 270 | changed-behavior | posts/alpha35-strict-keys-search-path.md | assert | Map.Has throws TypeError for a Float key instead of returning false. |
| 277 | error | novel | load | Reading Size from a struct prototype throws TypeError because the property expects an instance. |
| 298 | struct | novel | load | A struct can contain more than one union block, each overlaying its own members in sequence. |
| 304 | changed-behavior | examples/alpha29/03_builtins_unset.ahk | assert | DeleteProp returns no value when the property does not exist, where v2.0 returned an empty string. |
| 310 | builtin | novel | runtime | DllCall accepts a numeric class as a parameter type together with a plain number argument. |
| 312 | error | novel | load | An instance of an ordinary class with typed properties cannot be passed as a DllCall Ptr argument and throws PropertyError. |
| 313 | module | novel | load | A Module object can be used as a Map key. |
| 314 | changed-behavior | fork docs/alpha/v2.1-alpha.40.md | load | A standalone ternary, nested or not, can run calls that return no value in any arm; alpha.39 threw UnsetError unless the call that ran was the last one written. |
| 315 | syntax | novel | load | A standalone ternary accepts unset as an arm, which gives a one-line conditional call to a function that returns no value. |
| 316 | syntax | novel | load | A standalone ternary can pair a call that returns no value with a plain value in the other arm; alpha.39 threw UnsetError when the call ran. |
| 317 | changed-behavior | novel | load | A ternary whose chosen arm returns no value throws UnsetError in return, an assignment and a fat-arrow body, although a fat arrow that calls the same function directly returns no value. |
| 318 | module | fork docs/alpha/v2.1-alpha.40.md | load | Calling an imported function from a module that runs earlier runs the providing module's body first, at the point of the call. |
| 319 | module | fork docs/alpha/v2.1-alpha.40.md | load | Reading an imported function as a value, without calling it, runs the providing module's body at that point. |
| 320 | module | fork examples/alpha21/05_lazy_module_init.ahk | load | Module bodies run in reverse order of definition with __Main last, and an import by itself does not run the imported module early. |
| 321 | module | novel | load | An imported function reference inside an untaken branch or an uncalled function does not run the providing module; the module runs when the reference executes. |
| 322 | module | novel | load | Two modules can hold references to each other's functions; the second module's body runs once in the middle of the first and does not re-enter it. |
| 323 | builtin | fork qa/tests/test_alpha40.ahk | load | DllCall passes five integer arguments intact to a function that returns a 16-byte struct through a hidden return pointer. |
| 324 | builtin | fork qa/tests/test_alpha40.ahk | load | A typed callback that returns a struct over 8 bytes reads mixed Float32 and Float64 parameters from the registers of their shifted argument slots. |
| 325 | builtin | fork docs/alpha/v2.1-alpha.40.md | runtime | On x64 a typed callback reads Float64 parameters from the xmm registers, so a native caller that leaves the integer registers empty still delivers them. |
| 326 | changed-behavior | fork docs/alpha/v2.1-alpha.40.md | assert | Hotstring() throws "Invalid option." for an unrecognised option and puts the text from the first bad character in Extra (also in v2.0.32 and later). |
| 327 | module | novel | load | A_Args is a global of __Main and not a built-in variable, so code in another module cannot see it. |
| 328 | builtin | novel | runtime | CallbackCreate accepts a typed array class as a pointer-passed parameter type and rejects it as a return type with ValueError. |
| 329 | struct | novel | load | Taking & of a nested struct or numeric-subclass field returns the embedded object itself at its byte offset, while & on a primitive or pointer field returns a PropRef. |
| 330 | struct | novel | load | Assigning a typed array to a T.Ptr struct field decays it to a pointer while reads from the owner return the array and an unowned At view over the same bytes reads element 1 as T. |
| 331 | builtin | fork docs/alpha/v2.1-alpha.34.md | runtime | DllCall allows a typed array instance to decay to its element type's Ptr parameter type. |
| 332 | struct | fork docs/alpha/v2.1-alpha.38.md | load | A Class(StructClass.Ptr) subclass with its own __Value getter can be used as a struct field type and runs that getter on read. |
| 333 | struct | fork docs/alpha/v2.1-alpha.38.md | load | A Class(Int32) subclass with custom __Value accessors can be used as a struct field type, transforming reads and writes over its 4-byte storage. |
| 334 | struct | fork docs/alpha/v2.1-alpha.38.md | load | Before a struct closes, GetOwnPropDesc omits calculated Offset and preserves a field-name Offset and Pack; after ObjGetDataSize closes it, Offset becomes the integer byte offset. |
| 335 | error | fork docs/alpha/v2.1-alpha.38.md | load | Structs that contain themselves directly, through a typed array, or mutually by value parse cleanly while open and throw TypeError "Invalid struct." when closed. |
| 336 | struct | novel | load | #StructPack inside a struct body scopes packing to that struct without leaking to later structs, and bare #StructPack resets packing to natural alignment mid-struct. |
| 337 | struct | fork docs/alpha/v2.1-alpha.38.md | load | DefineProp accepts a per-field Pack option on a typed property so a single field overrides natural alignment without #StructPack. |
| 338 | struct | novel | load | A typed struct property defined with Enumerable false is omitted by Props while staying part of the struct layout and readable by name. |
| 339 | error | fork docs/alpha/v2.1-alpha.34.md | load | Calling Clone on an ordinary class instance that has typed properties throws TypeError instead of copying or throwing MethodError. |
| 340 | struct | fork docs/alpha/v2.1-alpha.36.md | load | ObjCreateWithDataPtr runs a struct's __Delete on release (including for address 0), whereas StructClass.At skips __Delete. |
| 341 | builtin | fork qa/tests/test_alpha36.ahk | runtime | ObjCreateWithDataPtr can construct a Map subclass with an attached data pointer while skipping __New and preserving both map entries and own properties. |
| 342 | error | fork docs/alpha/v2.1-alpha.38.md | runtime | Both Struct.Array.Prototype and individual typed array class prototypes reject new typed properties via DefineProp even before any instance exists. |
| 343 | error | fork docs/alpha/v2.1-alpha.38.md | load | NumGet and NumPut throw ValueError when given a numeric subclass created with Class(Int32) or a field-bearing Struct class as the type. |
| 344 | struct | novel | load | Struct.Prototype.__New assigns typed fields in reverse declaration order, so in a union the earlier-declared field overwrites the later one. |
| 345 | error | novel | load | Even when struct fields declare default initializers, the struct constructor still requires all field arguments and throws TypeError if unset is passed for a field. |
| 346 | builtin | novel | load | ObjGetDataSize returns 0 for plain objects and Buffers without throwing, and returns the padded layout size for struct instances, typed class prototypes and typed array prototypes. |
| 347 | struct | novel | load | While a typed class is still open its prototype's Base is writable, once instantiated assigning Base throws "Property is read-only.", and assigning a Struct prototype as Base throws "Invalid base.". |
| 348 | builtin | novel | runtime | PropRef(obj, name) constructs a property reference that works with dereference and ByRef, while IsSetRef rejects a PropRef with TypeError. |
| 349 | syntax | novel | load | Defining __Ref(name) on a user class intercepts &obj.prop and can return any custom object with a __Value property for ByRef and dereference. |
| 350 | syntax | novel | load | Taking &obj[] produces a PropRef bound to __Item, so dereference and ByRef read and write through a parameterless __Item property. |
| 351 | unset | novel | assert | A standalone call to a fat-arrow wrapper succeeds when the wrapped function never returns a value, but throws UnsetError when it has a return expression and falls through. |
| 352 | unset | fork docs/alpha/v2.1-alpha.29.md | load | Fat-arrow blank-unset propagation does not extend to property getters, so calling a fat-arrow function that reads an unset property throws UnsetError even standalone. |
| 353 | unset | fork docs/alpha/v2.1-alpha.29.md | load | Explicit return (a?) and return unset yield no value to callers while still allowing standalone calls without throwing. |
| 354 | unset | fork docs/alpha/v2.1-alpha.29.md | load | An unset maybe-variable short-circuits comparisons and logical operators to no value, including (u? // 5) and (u? && 1), while short-circuited right arms (1 // u?) and (0 && u?) still yield 1 and 0. |
| 355 | unset | fork docs/alpha/v2.1-alpha.29.md | load | An unset maybe-variable propagates no value through unary, concatenation, bitwise, ternary condition, taken ternary arm and is operators, while an untaken ternary arm is skipped. |
| 356 | unset | novel | load | Both ++(x?) and (x?)++ short-circuit to no value without throwing and leave x unset, while incrementing a set variable normally. |
| 357 | changed-behavior | fork docs/alpha/v2.1-alpha.29.md | assert | In v2.1 mode Array.Delete on an empty slot returns no value instead of an empty string, so assigning its result throws UnsetError. |
| 358 | changed-behavior | fork docs/alpha/v2.1-alpha.29.md | assert | In v2.1 mode Array.RemoveAt on an empty slot returns no value instead of an empty string, so assigning its result throws UnsetError. |
| 359 | changed-behavior | novel | assert | In v2.1 mode Array.Get without a default returns no value for an empty slot instead of throwing UnsetItemError. |
| 360 | changed-behavior | novel | assert | In v2.1 mode Map.Delete on a missing key returns no value instead of throwing UnsetItemError. |
| 361 | changed-behavior | fork docs/alpha/v2.1-alpha.29.md | assert | In v2.1 mode reading Any.Prototype.Base returns no value instead of an empty string. |
| 362 | changed-behavior | fork docs/alpha/v2.1-alpha.29.md | assert | In v2.1 mode unassigned InputHook callback properties such as OnEnd and OnChar return no value instead of an empty string. |
| 363 | changed-behavior | fork docs/alpha/v2.1-alpha.29.md | assert | In v2.1 mode GuiFromHwnd, GuiCtrlFromHwnd and MenuFromHandle return no value instead of an empty string when given an unowned handle such as 0. |
| 364 | changed-behavior | fork docs/alpha/v2.1-alpha.35.md | assert | In v2.1 mode indexing an Array with a non-numeric string or object throws TypeError instead of IndexError, while numeric strings still convert. |
| 365 | changed-behavior | novel | assert | In v2.1 mode Array.Has, Array.Delete, Array.InsertAt and Array.RemoveAt all reject a Float index with TypeError where v2.0 truncated it to an integer. |
| 366 | changed-behavior | novel | assert | In v2.1 mode Map.Get and Map.Delete throw TypeError for a Float key instead of UnsetItemError, while the equivalent string key remains valid. |
| 367 | changed-behavior | fork docs/alpha/v2.1-alpha.37.md | assert | Indexing a method property such as obj.M[1] throws PropertyError because Func has no __Item, whereas v2.0 threw TypeError. |
| 368 | error | fork docs/alpha/v2.1-alpha.37.md | load | IsSet(o.x.y) makes only the final member optional so a missing intermediate throws PropertyError, and IsSet(arr[i]) still throws IndexError for out-of-bounds or zero indexes. |
| 369 | unset | fork docs/alpha/v2.1-alpha.34.md | load | Dynamic property access obj.%k?% with an unset key short-circuits to no value without invoking __Item. |
| 370 | syntax | fork docs/alpha/v2.1-alpha.39.md | load | Block-bodied function expressions are accepted in the single-statement bodies of else, loop and try. |
| 371 | syntax | novel | load | A named function expression returned from an outer function captures outer locals as a closure while recursing on its own name and preserving Name. |
| 372 | module | novel | load | Placing #Requires AutoHotkey v2.0 inside a #Module gives that module v2.0 compatibility mode (empty-string returns and Float Map keys) while restoring #Requires v2.1 in __Main keeps __Main in v2.1 mode. |
| 373 | changed-behavior | fork docs/alpha/v2.1-alpha.34.md | assert | Placing #Requires AutoHotkey v2.0 inside a function puts nested functions declared after it in v2.0 mode (allowing Float Map keys and empty returns) and automatically reverts to v2.1 mode when the enclosing function ends. |
| 374 | module | fork docs/alpha/v2.1-alpha.38.md | load | A nested function with no #Import of its own inherits its enclosing function's wildcard #Import over the module's global wildcard import, while module-level code still reads the global import. |
| 375 | module | fork docs/alpha/v2.1-alpha.31.md | load | Although wildcard imports skip underscore-prefixed module names, an explicit #Import Mod {_name} brings those underscore names into scope. |
| 376 | module | fork docs/alpha/v2.1-alpha.20.md | load | #Import Mod {} binds only the Module object into scope without importing any of the module's members. |
| 377 | module | fork docs/alpha/v2.1-alpha.24.md | load | #Import Export BaseM {*} re-exports all non-underscore names from BaseM through a facade module while keeping underscore names private. |
| 378 | module | fork docs/alpha/v2.1-alpha.38.md | load | When a module's body runs early because of a reference inside a function, A_ThisFunc in the module body is blank rather than the calling function's name. |
| 379 | module | novel | load | Both a class and a struct can extend an imported class or struct alias from another module while preserving super calls, memory layout and is checks. |
| 380 | module | novel | load | Calling Module.__Ref(name) directly returns a VarRef (which IsSetRef accepts), unlike Object.__Ref which returns a PropRef. |
| 381 | module | fork docs/alpha/v2.1-alpha.38.md | load | Directly assigning an imported module variable (copied := x) in a module that runs earlier triggers the providing module's body before reading x. |
| 382 | module | fork docs/alpha/v2.1-alpha.32.md | load | A loop ending with until as the last line of a #Module section loads and executes cleanly. |
| 383 | builtin | novel | runtime | Props on a primitive yields an empty enumerator, and Props(v) snapshots the variable's value so reassigning v mid-loop does not switch the enumerated object. |
| 384 | builtin | novel | runtime | A dynamic getter defined with Enumerable false is omitted by Props while still callable by name, and GetOwnPropDesc omits the Enumerable key from its returned descriptor. |
| 385 | error | fork docs/alpha/v2.1-alpha.38.md | assert | DllCall throws TypeError when passed Any.Prototype for a typed Ptr parameter or a plain object for an IntPtr parameter. |
| 386 | builtin | novel | load | Typed callbacks support Float32 parameters and return values, and a StructClass.Ptr callback parameter can mutate the caller's struct fields in place. |
| 387 | builtin | fork docs/alpha/v2.1-alpha.38.md | load | CallbackCreate accepts a derived struct class that declares no typed fields of its own (only inherited fields and methods) even before any instance exists. |
| 388 | builtin | fork docs/alpha/v2.1-alpha.34.md | runtime | NumPut accepts multiple heterogeneous numeric class pairs in a single call and NumGet reads each back with its class. |
| 389 | builtin | fork docs/alpha/v2.1-alpha.25.md | assert | ahk_opt Hidden0 suppresses hidden-window detection for a single WinExist call even when DetectHiddenWindows(true) is active, without changing A_DetectHiddenWindows. |
| 390 | builtin | fork docs/alpha/v2.1-alpha.25.md | assert | ahk_opt Hidden forwards through ahk_group lookups and combines with ahk_opt RegEx without altering global DetectHiddenWindows or TitleMatchMode. |
| 391 | struct | fork examples/alpha37/01_struct_constructors.ahk | load | A struct can be declared nested inside an ordinary class, producing an Outer.Inner Struct subclass. |
| 392 | error | novel | load | Calling GetOwnPropDesc directly on a struct prototype throws MethodError (unlike an ordinary typed class), so struct field descriptors must be queried via Object.Prototype.GetOwnPropDesc.Call. |
