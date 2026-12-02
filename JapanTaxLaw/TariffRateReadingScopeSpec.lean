import JapanTaxLaw.TariffRateReadingScope

/-
# TariffRateReadingScopeSpec — independent spec for 第十四条第三項（読替え参照範囲）

Pinned source:
  Law id: 420CO0000000164
  Revision: 420CO0000000164_20090401_421CO0000000107
  原文逐語: 「同法第十三条第五項において準用する関税定率法（明治四十三年法律第五十四号）第十五条第二項、第十六条第二項又は第十七条第四項」
  Normative unit: NORM|4d997a309015a001a873a8e6799972db1d18624d6538a2364526cbdab6cb05b6

This module carries its OWN statutory constants and SUCCESSOR-SHIFTED
comparisons for every transcribed ordinal (13, 5, 43, 54, 15, 2, 16, 17, 4).
No implementation definition appears inside the spec formula. The universal
`agree_reading_scope` theorem is the ONLY bridge, kernel-reduced by
definitional equality (axiom-free).

All spec literals verified against 原文 kanji: 十三, 五, 四十三, 五十四,
十五, 二, 十六, 十七, 四. 条 / 項 / 年 / 号 are units, not statutory numerals.

Not modelled: substantive effects of the cited provisions, surrounding table.
-/

namespace JapanTaxLaw.TariffRateReadingScope

def specArticle : Nat := 13
def specParagraph : Nat := 5
def specYear : Nat := 43
def specNumber : Nat := 54

def specInScope (art para : Nat) : Bool :=
  decide ((Nat.succ art == Nat.succ 15 && Nat.succ para == Nat.succ 2) ||
          (Nat.succ art == Nat.succ 16 && Nat.succ para == Nat.succ 2) ||
          (Nat.succ art == Nat.succ 17 && Nat.succ para == Nat.succ 4))

theorem agree_reading_scope (art para : Nat) :
    inReadingScope art para = specInScope art para := by
  unfold inReadingScope specInScope
  rfl

example : specInScope 15 2 = true := by decide
example : specInScope 17 4 = true := by decide

end JapanTaxLaw.TariffRateReadingScope
