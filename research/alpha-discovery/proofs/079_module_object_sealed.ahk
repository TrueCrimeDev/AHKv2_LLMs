;@claim: Assigning an undefined name through a module object throws PropertyError instead of creating a variable.
;@category: error
;@source: novel
;@novel-check: grep "Module.{0,60}PropertyError" both orders in posts, wiki, examples, advent found no match
;@mutate: r = "PropertyError" => r = "created"
#Requires AutoHotkey v2.1-alpha.37
Chk(c) => c ? 0 : ExitApp(14)
#Module St
global N := 1
#Module __Main
#Import St
r := "created"
try St.Fresh := 1
catch Error as e
    r := Type(e)
Chk(r = "PropertyError")
Print("PASS 079")
