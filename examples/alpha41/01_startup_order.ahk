; alpha.41: __Main runs first, and #Import runs a module before its importer
;
; Alpha.40 ran modules in reverse order of creation with __Main last.
#Requires AutoHotkey v2.1-alpha.41

Print("1. __Main")

; Nothing imports Audit, so it runs after __Main, in order of definition.
#Module Audit
Print("2. Audit")

; Server imports Database, which is defined later. Database still runs first,
; so Server can use its variables straight away.
#Module Server
#Import Database {Connection}
Print("4. Server uses " Connection)

#Module Database
global Connection := "db://local"
Print("3. Database")
