import JapanTaxLaw.TaxFinance

/-
# HighPolyethyleneTerephthalateAntidumpingSeparateTariff

Law: 429CO0000000234 (高重合度ポリエチレンテレフタレートに対して課する不当廉売関税に関する政令)
Revision: 429CO0000000234_20230204_505CO0000000028
Enforcement date: 2023-02-04
Raw snapshot: data/raw/429CO0000000234_20230204_505CO0000000028.law.json
Raw SHA-256: 83f1b51794092f8186f8eae7d52fbb2344d0b801850b609bec3f3fa2d8e700ad
Article 4, paragraph 1, `LawBody[2]/MainProvision/MainProvision[3]/Article:4/Article#4/Paragraph#1/ParagraphSentence/Sentence#1`
Normative id: NORM|002a3c8c2e720b21e564754ec9a062aba7c45e506e32a4584866b889f66103f9

Verbatim source:
「特定貨物又は暫定不当廉売関税賦課貨物に課する不当廉売関税及び法の別表の税率（条約中に関税について特別の規定があり当該特別の規定の適用がある場合にあっては、当該特別の規定による税率とする。）による関税については、それぞれ別個の関税として関税法（昭和二十九年法律第六十一号）第二章の規定を適用する。」

Modeled computable slice:
* two distinct duty streams remain distinct;
* Customs Law chapter 2 applies separately to each stream;
* tariff-rate duty uses the Customs Law appended-table rate unless a treaty special rate provision is present and applies, in which case it uses that rate.

Not modeled: numeric duty rates, whether goods qualify as 特定貨物/暫定不当廉売関税賦課貨物,
whether a treaty special provision exists or applies, and other articles. No legal correctness claim.
No `sorry`, `admit`, `axiom`, `Classical.choice`, `propext`, or `Quot.sound`.
-/

namespace JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff

/-- The two separate duty streams in article 4. -/
inductive DutyStream where
  | antidumpingDuty
  | tariffRateDuty
  deriving DecidableEq, Repr

/-- Customs Law chapter 2 is applied separately to every stream. -/
def applyChapterTwoSeparately (_ : DutyStream) : Bool := true

/-- The two duty streams, kept distinct. -/
def dutyStreams : List DutyStream := [.antidumpingDuty, .tariffRateDuty]

/-- No merging of the two streams. -/
def separateDutyCount : Nat := 2

/-- Rate basis for the tariff-rate duty. -/
inductive RateBasis where
  | appendedTable
  | treatySpecialRate
  deriving DecidableEq, Repr

/-- A treaty special rate applies only when the caller establishes `treatySpecialRateApplies`. -/
def selectRateBasis (treatySpecialRateApplies : Bool) : RateBasis :=
  if treatySpecialRateApplies then .treatySpecialRate else .appendedTable

theorem applyChapterTwoSeparately_all (d : DutyStream) : applyChapterTwoSeparately d = true := by rfl
theorem antidumping_not_tariff : DutyStream.antidumpingDuty ≠ DutyStream.tariffRateDuty := by decide
theorem dutyStreams_length : dutyStreams.length = 2 := by rfl
theorem separateDutyCount_value : separateDutyCount = 2 := by rfl
theorem selectRateBasis_false : selectRateBasis false = RateBasis.appendedTable := by rfl
theorem selectRateBasis_true : selectRateBasis true = RateBasis.treatySpecialRate := by rfl

end JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff
