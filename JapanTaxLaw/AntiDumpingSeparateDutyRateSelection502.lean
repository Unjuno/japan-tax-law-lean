import JapanTaxLaw.TaxFinance

/-
# AntiDumpingSeparateDutyRateSelection502 — トリス（クロロプロピル）ホスフェートに対して課する不当廉売関税に関する政令 第四条

Pinned source:
  Law id: 502CO0000000208
  Revision: 502CO0000000208_20200917_502CO0000000279
  Raw snapshot: data/raw/502CO0000000208_20200917_502CO0000000279.law.json
  Exact source_path:
  LawBody[2]/MainProvision/MainProvision[3]/Article:4/Article#4/Paragraph#1/ParagraphSentence/Sentence#1
  Normative unit: NORM|0b0e39e97bf30ed716d1367de9f508acc531a866428b286eaeb16c5b540f2e7c
  SHA-256 (raw bytes): c5816ed343fd43bd097aa26807f58b8d7d5c64a9d1236088c153cb30e652f929

Verbatim 原文 needle, scoped to Article 4:
  「特定貨物又は暫定不当廉売関税賦課貨物に課する不当廉売関税及び法の別表の税率（条約中に関税について特別の規定があり当該特別の規定の適用がある場合にあっては、当該特別の規定による税率とする。）による関税については、それぞれ別個の関税として関税法（昭和二十九年法律第六十一号）第二章の規定を適用する。」

Variable contract:
  `Duty` = the duties named in the article: 不当廉売関税 (`antiDumping`) and
  the 関税 at the applicable rate (`tariff`).
  `applicableRate schedule treaty` = the 法の別表 rate, EXCEPT that when a
  treaty special provision applies (`treaty = some r`) the treaty rate `r` is
  used (条約中に関税について特別の規定があり…当該特別の規定による税率).
  `dutiesFor` lists the two duties, applied separately (`separateDuties`).

Scope: ONLY the rate-selection condition/exception and the "separate duties"
effect of Article 4. 特定貨物 / 暫定不当廉売関税賦課貨物 の定義, the actual rate
amounts, and Customs Act Chapter II itself are NOT MODELLED.
LEGAL_REVIEW_PENDING: this is not a legal opinion.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502

/-- 本条が名指す関税。 -/
inductive Duty
  | antiDumping
  | tariff
  deriving DecidableEq, Repr

/-- 適用税率: 別表の税率。ただし条約の特別規定が適用される場合は条約による税率。 -/
def applicableRate (scheduleRate : Nat) (treatyRate : Option Nat) : Nat :=
  match treatyRate with
  | some r => r
  | none => scheduleRate

/-- 別個の関税として適用する関税の列。 -/
def dutiesFor (_ : Option Nat) : List Duty :=
  [Duty.antiDumping, Duty.tariff]

/-- 関税の数。 -/
def dutyCount (treatyRate : Option Nat) : Nat := (dutiesFor treatyRate).length

/-- それぞれ別個の関税として適用する。 -/
def separateDuties : Bool := true

/-- 条約の特別規定が適用される場合の税率。 -/
theorem rate_uses_treaty (s r : Nat) : applicableRate s (some r) = r := rfl

/-- 特別規定がない場合は別表の税率。 -/
theorem rate_uses_schedule (s : Nat) : applicableRate s none = s := rfl

/-- 二個の関税。 -/
theorem duty_count (t : Option Nat) : dutyCount t = 2 := by
  cases t <;> rfl

end JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502
