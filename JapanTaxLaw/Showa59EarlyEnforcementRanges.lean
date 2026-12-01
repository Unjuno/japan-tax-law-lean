import JapanTaxLaw.TaxFinance

/-
# Showa59EarlyEnforcementRanges — 国連軍地位協定所得税法等臨時特例法施行令 附則第一条ただし書

Pinned source:
  Law id: 329CO0000000128
  Official title: 日本国における国際連合の軍隊の地位に関する協定の実施に伴う所得税法等の臨時特例に関する法律施行令
  Law type: Cabinet Order (政令)
  Revision: 329CO0000000128_20190107_430CO0000000161
  Raw snapshot: data/raw/329CO0000000128_20190107_430CO0000000161.law.json
  sha256: e2b739a86758fd1ccdf824c37be7de5557ee9831dbe7486c37872d21fb53f95d
  Statutory article: 附則 第一条 (Sentence 2)
  Source path: LawBody[10]/SupplProvision/SupplProvision[1]/Article:1/Article#1/
               Paragraph#1/ParagraphSentence/Sentence#2
  Normative unit id: NORM|bed9b3b91b41838c27c05ce72407b844534db444a8af3b870cbf57297dbaa5b0

原文逐語（pinned, 一字一句改変なし, EXCEPTION, verbatim-unique in whole law）:
  「ただし、第二条、第四条から第十三条まで及び第二十条の改正規定並びに附則第四条から第九条までの規定は、昭和五十九年九月一日から施行する。」

Variable contract:
  `suppl : Bool` — true for 附則 provisions, false for 本則 provisions.
  `n : Nat` — the article number (条), domain Nat, unit: article ordinal.
  `y m d : Nat` — Japanese-era year / month / day of the enforcement date
  (昭和59 = 59, 九 = 9, 一 = 1), unit: calendar date components.
  The early-enforcement exception applies exactly when the date is
  (59, 9, 1) and the provision is in the enumerated set:
    本則: 2, 4..13, 20  |  附則: 4..9.

Scope: ONLY this enumerated exception and its fixed date. Gregorian
conversion, the general enforcement rule for the remaining provisions, and
other supplementary articles are NOT MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.Showa59EarlyEnforcementRanges

/-- 昭和五十九年九月一日 = (59, 9, 1). -/
def enforcementYear : Nat := 59
def enforcementMonth : Nat := 9
def enforcementDay : Nat := 1

/-- 本則の対象条: 2, 4..13, 20. -/
def inMainScope (n : Nat) : Bool :=
  decide (n == 2 || (4 <= n && n <= 13) || n == 20)

/-- 附則の対象条: 4..9. -/
def inSupplScope (n : Nat) : Bool :=
  decide (4 <= n && n <= 9)

/-- この例外の適用対象か（条番号と本則/附則の別）。 -/
def inScope (suppl : Bool) (n : Nat) : Bool :=
  if suppl then inSupplScope n else inMainScope n

/-- この例外の施行日か。 -/
def isEarlyDate (y m d : Nat) : Bool :=
  decide (y == enforcementYear && m == enforcementMonth && d == enforcementDay)

/-- 例外の適用: 指定日 かつ 列挙された条。 -/
def appliesEarly (suppl : Bool) (n y m d : Nat) : Bool :=
  isEarlyDate y m d && inScope suppl n

theorem main_art2 : inMainScope 2 = true := by decide
theorem main_art3_excluded : inMainScope 3 = false := by decide
theorem main_art13 : inMainScope 13 = true := by decide
theorem main_art14_excluded : inMainScope 14 = false := by decide
theorem main_art20 : inMainScope 20 = true := by decide
theorem suppl_art9 : inSupplScope 9 = true := by decide
theorem suppl_art10_excluded : inSupplScope 10 = false := by decide

end JapanTaxLaw.Showa59EarlyEnforcementRanges
