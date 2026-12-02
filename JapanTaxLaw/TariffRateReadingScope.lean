import JapanTaxLaw.TaxFinance

/-
# TariffRateReadingScope — 関税定率法等の一部改正法施行令 第十四条第三項（読替えParking参照範囲）

Pinned source:
  Law id: 420CO0000000164
  Official title: 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令
  Law type: Cabinet Order (政令)
  Revision: 420CO0000000164_20090401_421CO0000000107
  Raw snapshot: data/raw/420CO0000000164_20090401_421CO0000000107.law.json
  sha256: f151fa2897b78abea4318281271a53637b198c0549e24abcbaae6b7c4508baba
  Statutory article: 第十四条 (attr.Num = "14"), 第三項, table cell sentence
  Source path: LawBody[2]/MainProvision/MainProvision[13]/Article:14/Article#14/
               Paragraph#3/TableStruct/Table/TableRow/TableColumn/Sentence
  Normative unit id: NORM|4d997a309015a001a873a8e6799972db1d18624d6538a2364526cbdab6cb05b6

原文逐語（pinned, 一字一句改変なし, READING, verbatim-unique in whole law）:
  「同法第十三条第五項において準用する関税定率法（明治四十三年法律第五十四号）第十五条第二項、第十六条第二項又は第十七条第四項」

Variable contract:
  `art`, `para : Nat` — the article and paragraph ordinals of a 関税定率法
  provision being checked against this reading scope. Unit: ordinal (no
  physical dimension). Domain: Nat (positive ordinals; 0 is outside).
  The reading via 関税法施行令 第十三条第五項 picks out exactly the pairs
  (15,2), (16,2), (17,4) of 関税定率法 (明治43年法律第54号).

Scope: ONLY the enumerated cross-reference target set and its metadata.
The substantive effects of those provisions and the surrounding table are
NOT MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.TariffRateReadingScope

/-- 準用元: 同法第十三条第五項. -/
def readingArticle : Nat := 13
def readingParagraph : Nat := 5

/-- 被準用法: 関税定率法 明治43年法律第54号. -/
def citedLawYear : Nat := 43
def citedLawNumber : Nat := 54

/-- 読替えの対象条項: (15,2), (16,2), (17,4). -/
def inReadingScope (art para : Nat) : Bool :=
  decide ((art == 15 && para == 2) ||
          (art == 16 && para == 2) ||
          (art == 17 && para == 4))

theorem art15_2_in : inReadingScope 15 2 = true := by decide
theorem art15_3_out : inReadingScope 15 3 = false := by decide
theorem art16_1_out : inReadingScope 16 1 = false := by decide
theorem art17_4_in : inReadingScope 17 4 = true := by decide
theorem art18_4_out : inReadingScope 18 4 = false := by decide

end JapanTaxLaw.TariffRateReadingScope
