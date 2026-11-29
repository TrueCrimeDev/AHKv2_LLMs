; The workshop's boot shelf. Every module below is a part of the sleigh's firmware.
; This top section lists them all so a script can find them.

#Import Alder
#Import Ash
#Import Aspen
#Import Bay
#Import Beech
#Import Birch
#Import Box
#Import Cedar
#Import Cherry
#Import Cypress
#Import Elder
#Import Elm
#Import Fig
#Import Fir
#Import Ginkgo
#Import Hazel
#Import Hemlock
#Import Holly
#Import Hornbeam
#Import Juniper
#Import Larch
#Import Laurel
#Import Lilac
#Import Linden
#Import Maple
#Import Myrtle
#Import Oak
#Import Olive
#Import Pear
#Import Pine
#Import Plane
#Import Plum
#Import Poplar
#Import Redwood
#Import Rowan
#Import Spruce
global Shelf := Map("Alder", Alder, "Ash", Ash, "Aspen", Aspen, "Bay", Bay, "Beech", Beech, "Birch", Birch, "Box", Box, "Cedar", Cedar, "Cherry", Cherry, "Cypress", Cypress, "Elder", Elder, "Elm", Elm, "Fig", Fig, "Fir", Fir, "Ginkgo", Ginkgo, "Hazel", Hazel, "Hemlock", Hemlock, "Holly", Holly, "Hornbeam", Hornbeam, "Juniper", Juniper, "Larch", Larch, "Laurel", Laurel, "Lilac", Lilac, "Linden", Linden, "Maple", Maple, "Myrtle", Myrtle, "Oak", Oak, "Olive", Olive, "Pear", Pear, "Pine", Pine, "Plane", Plane, "Plum", Plum, "Poplar", Poplar, "Redwood", Redwood, "Rowan", Rowan, "Spruce", Spruce)

#Module Clock
Tick() {
    static n := 0
    return ++n
}

#Module Alder
#Import Clock
#Import Box {Hum as BoxHum}
#Import Redwood {Glow as RedwoodGlow}
#Import Cypress {Glow as CypressGlow}
#Import Fir {Hum as FirHum}
global Boot := Clock.Tick()
global Hum := Mod((BoxHum ?? 7) + (RedwoodGlow ?? 8) * 2 + 16, 1009)
global Glow := Mod(Hum + (CypressGlow ?? 8) + (FirHum ?? 4), 1009)

#Module Ash
#Import Clock
#Import Bay {Hum as BayHum}
#Import Beech {Glow as BeechGlow}
#Import Birch {Glow as BirchGlow}
global Boot := Clock.Tick()
global Hum := Mod((BayHum ?? 9) * 2 + (BeechGlow ?? 8) * 3 + 2, 1009)
global Glow := Mod(Hum + (BirchGlow ?? 3) + (BeechGlow ?? 7) * 4, 1009)

#Module Aspen
#Import Clock
#Import Cypress {Hum as CypressHum}
#Import Hemlock {Hum as HemlockHum}
global Boot := Clock.Tick()
global Hum := Mod((CypressHum ?? 4) + (HemlockHum ?? 1) * 3 + 19, 1009)
global Glow := Mod((CypressHum ?? 4) + Hum * 2, 1009)

#Module Bay
#Import Clock
#Import Laurel {Glow as LaurelGlow}
#Import Larch {Hum as LarchHum}
#Import Box {Glow as BoxGlow}
global Boot := Clock.Tick()
global Hum := Mod((LaurelGlow ?? 8) * 3 + 3, 1009)
global Glow := Mod((LarchHum ?? 3) + (BoxGlow ?? 5) * 3 + Hum * 3, 1009)

#Module Beech
#Import Clock
#Import Laurel {Glow as LaurelGlow}
#Import Plane {Glow as PlaneGlow}
global Boot := Clock.Tick()
global Hum := Mod((LaurelGlow ?? 9) * 5 + 10, 1009)
global Glow := Mod((PlaneGlow ?? 3) + Hum, 1009)

#Module Birch
#Import Clock
#Import Oak {Glow as OakGlow}
#Import Cedar {Hum as CedarHum}
#Import Poplar {Hum as PoplarHum}
#Import Holly {Glow as HollyGlow}
global Boot := Clock.Tick()
global Hum := Mod((OakGlow ?? 4) * 2 + (CedarHum ?? 6) + 13, 1009)
global Glow := Mod((PoplarHum ?? 1) + (HollyGlow ?? 2) + Hum, 1009)

#Module Box
#Import Clock
#Import Ginkgo {Glow as GinkgoGlow}
#Import Lilac {Hum as LilacHum}
#Import Holly {Glow as HollyGlow}
#Import Redwood {Hum as RedwoodHum}
global Boot := Clock.Tick()
global Hum := Mod((GinkgoGlow ?? 9) + (LilacHum ?? 9) + 20, 1009)
global Glow := Mod(Hum * 3 + (HollyGlow ?? 6) + (RedwoodHum ?? 5) * 2, 1009)

#Module Cedar
#Import Clock
#Import Maple {Glow as MapleGlow}
#Import Oak {Hum as OakHum}
global Boot := Clock.Tick()
global Hum := Mod((MapleGlow ?? 7) + 4, 1009)
global Glow := Mod((OakHum ?? 2) + Hum, 1009)

#Module Cherry
#Import Clock
#Import Ginkgo {Hum as GinkgoHum}
#Import Pear {Glow as PearGlow}
#Import Hemlock {Glow as HemlockGlow}
global Boot := Clock.Tick()
global Hum := Mod((GinkgoHum ?? 7) + (PearGlow ?? 3) + 19, 1009)
global Glow := Mod((HemlockGlow ?? 7) + Hum * 2, 1009)

#Module Cypress
#Import Clock
#Import Rowan {Glow as RowanGlow}
#Import Fir {Hum as FirHum}
global Boot := Clock.Tick()
global Hum := Mod((RowanGlow ?? 8) + 11, 1009)
global Glow := Mod((FirHum ?? 2) * 3 + Hum * 2, 1009)

#Module Elder
#Import Clock
#Import Larch {Hum as LarchHum}
#Import Hemlock {Hum as HemlockHum}
#Import Bay {Hum as BayHum}
global Boot := Clock.Tick()
global Hum := Mod((LarchHum ?? 2) * 3 + 16, 1009)
global Glow := Mod(Hum + (HemlockHum ?? 6) + (BayHum ?? 6), 1009)

#Module Elm
#Import Clock
#Import Beech {Hum as BeechHum}
#Import Spruce {Glow as SpruceGlow, Hum as SpruceHum}
#Import Hemlock {Hum as HemlockHum}
global Boot := Clock.Tick()
global Hum := Mod((BeechHum ?? 8) * 3 + (SpruceGlow ?? 5) + 6, 1009)
global Glow := Mod((SpruceHum ?? 5) + (HemlockHum ?? 9) * 4 + Hum, 1009)

#Module Fig
#Import Clock
#Import Elm {Glow as ElmGlow}
#Import Ash {Hum as AshHum}
#Import Linden {Hum as LindenHum}
#Import Rowan {Hum as RowanHum}
global Boot := Clock.Tick()
global Hum := Mod((ElmGlow ?? 8) + (AshHum ?? 8) + 5, 1009)
global Glow := Mod(Hum * 3 + (LindenHum ?? 6) * 5 + (RowanHum ?? 9), 1009)

#Module Fir
#Import Clock
#Import Bay {Glow as BayGlow}
#Import Maple {Hum as MapleHum}
#Import Linden {Glow as LindenGlow}
global Boot := Clock.Tick()
global Hum := Mod((BayGlow ?? 4) + (MapleHum ?? 8) * 4 + 4, 1009)
global Glow := Mod((LindenGlow ?? 5) * 3 + Hum, 1009)

#Module Ginkgo
#Import Clock
#Import Pine {Hum as PineHum}
#Import Oak {Glow as OakGlow}
#Import Pear {Hum as PearHum}
global Boot := Clock.Tick()
global Hum := Mod((PineHum ?? 9) * 2 + 5, 1009)
global Glow := Mod((OakGlow ?? 9) * 2 + (PearHum ?? 2) * 3 + Hum * 3, 1009)

#Module Hazel
#Import Clock
#Import Olive {Hum as OliveHum}
#Import Pear {Hum as PearHum}
#Import Fig {Glow as FigGlow}
global Boot := Clock.Tick()
global Hum := Mod((OliveHum ?? 2) + 2, 1009)
global Glow := Mod((PearHum ?? 5) * 3 + (FigGlow ?? 6) * 2 + Hum, 1009)

#Module Hemlock
#Import Clock
#Import Birch {Hum as BirchHum}
#Import Elm {Hum as ElmHum}
global Boot := Clock.Tick()
global Hum := Mod((BirchHum ?? 3) * 4 + 12, 1009)
global Glow := Mod(Hum + (ElmHum ?? 5) * 3, 1009)

#Module Holly
#Import Clock
#Import Maple {Glow as MapleGlow}
#Import Poplar {Hum as PoplarHum}
#Import Pear {Hum as PearHum}
global Boot := Clock.Tick()
global Hum := Mod((MapleGlow ?? 9) * 4 + (PoplarHum ?? 2) + 5, 1009)
global Glow := Mod((PearHum ?? 1) + Hum * 2, 1009)

#Module Hornbeam
#Import Clock
#Import Laurel {Hum as LaurelHum}
#Import Hazel {Glow as HazelGlow}
#Import Ginkgo {Glow as GinkgoGlow}
global Boot := Clock.Tick()
global Hum := Mod((LaurelHum ?? 7) * 5 + (HazelGlow ?? 6) + 19, 1009)
global Glow := Mod((GinkgoGlow ?? 7) + Hum * 3, 1009)

#Module Juniper
#Import Clock
#Import Myrtle {Glow as MyrtleGlow}
#Import Elder {Hum as ElderHum}
#Import Larch {Hum as LarchHum}
global Boot := Clock.Tick()
global Hum := Mod((MyrtleGlow ?? 1) + (ElderHum ?? 2) * 5 + 20, 1009)
global Glow := Mod(Hum * 3 + (LarchHum ?? 7) * 3, 1009)

#Module Larch
#Import Clock
#Import Ash {Hum as AshHum}
#Import Elder {Hum as ElderHum}
global Boot := Clock.Tick()
global Hum := Mod((AshHum ?? 1) + 6, 1009)
global Glow := Mod(Hum * 2 + (ElderHum ?? 2), 1009)

#Module Laurel
#Import Clock
#Import Pine {Hum as PineHum}
#Import Fig {Glow as FigGlow}
global Boot := Clock.Tick()
global Hum := Mod((PineHum ?? 3) + 8, 1009)
global Glow := Mod(Hum * 2 + (FigGlow ?? 5) * 3, 1009)

#Module Lilac
#Import Clock
#Import Aspen {Hum as AspenHum}
#Import Birch {Glow as BirchGlow}
#Import Hornbeam {Glow as HornbeamGlow}
global Boot := Clock.Tick()
global Hum := Mod((AspenHum ?? 7) * 2 + 14, 1009)
global Glow := Mod((BirchGlow ?? 2) * 4 + (HornbeamGlow ?? 2) + Hum * 3, 1009)

#Module Linden
#Import Clock
#Import Larch {Glow as LarchGlow}
#Import Aspen {Hum as AspenHum}
#Import Cherry {Hum as CherryHum}
global Boot := Clock.Tick()
global Hum := Mod((LarchGlow ?? 8) * 4 + (AspenHum ?? 4) + 10, 1009)
global Glow := Mod((CherryHum ?? 7) * 4 + Hum, 1009)

#Module Maple
#Import Clock
#Import Alder {Glow as AlderGlow}
#Import Juniper {Hum as JuniperHum}
#Import Plum {Glow as PlumGlow}
#Import Birch {Hum as BirchHum}
global Boot := Clock.Tick()
global Hum := Mod((AlderGlow ?? 5) + (JuniperHum ?? 6) + 7, 1009)
global Glow := Mod((PlumGlow ?? 3) * 5 + Hum * 3 + (BirchHum ?? 5), 1009)

#Module Myrtle
#Import Clock
#Import Linden {Glow as LindenGlow}
#Import Beech {Hum as BeechHum}
global Boot := Clock.Tick()
global Hum := Mod((LindenGlow ?? 9) + 3, 1009)
global Glow := Mod((BeechHum ?? 5) + Hum, 1009)

#Module Oak
#Import Clock
#Import Beech {Hum as BeechHum}
#Import Ash {Glow as AshGlow}
#Import Fig {Hum as FigHum}
#Import Rowan {Hum as RowanHum}
global Boot := Clock.Tick()
global Hum := Mod((BeechHum ?? 7) * 5 + (AshGlow ?? 1) * 4 + 9, 1009)
global Glow := Mod((FigHum ?? 8) + Hum + (RowanHum ?? 6), 1009)

#Module Olive
#Import Clock
#Import Holly {Glow as HollyGlow}
#Import Pear {Glow as PearGlow}
#Import Plane {Hum as PlaneHum}
global Boot := Clock.Tick()
global Hum := Mod((HollyGlow ?? 2) + (PearGlow ?? 7) * 3 + 2, 1009)
global Glow := Mod((PlaneHum ?? 2) + Hum, 1009)

#Module Pear
#Import Clock
#Import Rowan {Hum as RowanHum}
#Import Redwood {Hum as RedwoodHum}
global Boot := Clock.Tick()
global Hum := Mod((RowanHum ?? 1) * 2 + 14, 1009)
global Glow := Mod(Hum * 3 + (RedwoodHum ?? 8), 1009)

#Module Pine
#Import Clock
#Import Elm {Hum as ElmHum}
#Import Ginkgo {Glow as GinkgoGlow}
global Boot := Clock.Tick()
global Hum := Mod((ElmHum ?? 7) + 11, 1009)
global Glow := Mod(Hum * 3 + (GinkgoGlow ?? 8), 1009)

#Module Plane
#Import Clock
#Import Fig {Glow as FigGlow}
#Import Aspen {Glow as AspenGlow}
global Boot := Clock.Tick()
global Hum := Mod((FigGlow ?? 2) * 4 + 6, 1009)
global Glow := Mod(Hum * 2 + (AspenGlow ?? 6), 1009)

#Module Plum
#Import Clock
#Import Pear {Glow as PearGlow}
#Import Hemlock {Glow as HemlockGlow}
#Import Beech {Glow as BeechGlow}
global Boot := Clock.Tick()
global Hum := Mod((PearGlow ?? 2) + 2, 1009)
global Glow := Mod((HemlockGlow ?? 1) + (BeechGlow ?? 5) + Hum * 3, 1009)

#Module Poplar
#Import Clock
#Import Larch {Hum as LarchHum}
#Import Hemlock {Glow as HemlockGlow}
#Import Alder {Hum as AlderHum}
global Boot := Clock.Tick()
global Hum := Mod((LarchHum ?? 2) * 3 + 13, 1009)
global Glow := Mod((HemlockGlow ?? 6) * 5 + Hum * 3 + (AlderHum ?? 6), 1009)

#Module Redwood
#Import Clock
#Import Ash {Hum as AshHum}
#Import Spruce {Glow as SpruceGlow}
#Import Plane {Hum as PlaneHum}
global Boot := Clock.Tick()
global Hum := Mod((AshHum ?? 7) + (SpruceGlow ?? 9) * 4 + 14, 1009)
global Glow := Mod(Hum * 2 + (PlaneHum ?? 2), 1009)

#Module Rowan
#Import Clock
#Import Lilac {Hum as LilacHum}
#Import Hazel {Glow as HazelGlow}
#Import Fig {Hum as FigHum}
#Import Hemlock {Hum as HemlockHum}
global Boot := Clock.Tick()
global Hum := Mod((LilacHum ?? 2) * 3 + (HazelGlow ?? 5) * 5 + 20, 1009)
global Glow := Mod((FigHum ?? 1) * 3 + Hum + (HemlockHum ?? 1) * 3, 1009)

#Module Spruce
#Import Clock
#Import Elm {Hum as ElmHum}
#Import Olive {Hum as OliveHum}
#Import Oak {Hum as OakHum}
global Boot := Clock.Tick()
global Hum := Mod((ElmHum ?? 6) * 5 + (OliveHum ?? 1) * 4 + 1, 1009)
global Glow := Mod((OakHum ?? 6) + Hum * 2, 1009)
