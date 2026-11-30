import JapanTaxLaw.TaxFinance

/-
# LocalAllocationTaxHeisei17Reading — 地方交付税法 附則第五条第五項（平成十七年度 都区調整の読替え）

Pinned source:
  Law id: 325AC0000000211
  Revision: 325AC0000000211_20261102_508AC0000000062
  Raw snapshot: data/raw/325AC0000000211_20261102_508AC0000000062.law.json
  sha256: 151df453a55442acb1cdca91f420bc5f7b04b914b85d86b575311ff6e3a7cd95
  Normative unit id: NORM|e78f6d9b6656ad2f410587651d8ef5db4526ea90e926caa8f41a0816105f0bbf
  Source path: LawBody[160]/SupplProvision/SupplProvision[3]/Article:5/Article#5/
               Paragraph#5/ParagraphSentence/Sentence#1
  Statutory article: 附則 第五条 第五項 第一文 (READING / 読み替え)

原文逐語（pinned, 一字一句改変なし）:
  「平成十七年度分の地方交付税における都及び特別区に係る普通交付税の額の算定に用いる基準財政収入額を算定する場合における…（以下省略せず pin JSON に全文保持）…とする。」

Variable contract:
  `AdjSlot` enumerates the eight statutory phrases that are read differently.
  `Phrase.original` = the phrase before the reading, `Phrase.substituted` =
  the phrase after the reading, `Phrase.unrelated` = any other text.
  `adjustmentRateNumerator` = 75, `adjustmentRateDenominator` = 100:
  「百分の七十五」 (75/100), unit: 割合 (dimensionless). `adjustedAmount`
  takes 円-denominated Nat amounts and returns a 円-denominated Nat.
  `substitutionCount` counts phrases, unit: 個.

Scope: ONLY the eight reading substitutions of this sentence and the 75/100
factor they embed. The triggering condition, the substantive art.14 calculation,
the delegated 総務省令 rate, the other adjustment amounts and all other
paragraphs are NOT MODELLED. This is a computable slice of one norm unit.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.LocalAllocationTaxHeisei17Reading

/-- The eight statutory phrases replaced by this 読み替え. -/
inductive AdjSlot where
  | lightOil
  | localConsumption
  | tobacco
  | automobile
  | business
  | tobaccoMunicipal
  | consumptionMunicipal
  | automobileMunicipal
  deriving BEq, DecidableEq

/-- A phrase of the scoped text. -/
inductive Phrase where
  | original (slot : AdjSlot)
  | substituted (slot : AdjSlot)
  | unrelated
  deriving BEq, DecidableEq

/-- The reading rule: every original phrase is read as its substituted form. -/
def readingSubstitution (p : Phrase) : Phrase :=
  match p with
  | Phrase.original slot => Phrase.substituted slot
  | other => other

/-- Apply the reading across a text. -/
def applyReading (text : List Phrase) : List Phrase :=
  text.map readingSubstitution

/-- Whether a phrase is one of the eight substitution targets. -/
def isTarget (p : Phrase) : Bool :=
  match p with
  | Phrase.original _ => true
  | _ => false

/-- Number of original target phrases in a text. Unit: 個. -/
def substitutionCount (text : List Phrase) : Nat :=
  text.foldl (fun acc p => if isTarget p then acc + 1 else acc) 0

/-- 「百分の七十五」 — numerator and denominator of the statutory rate. -/
def adjustmentRateNumerator : Nat := 75
def adjustmentRateDenominator : Nat := 100

/-- The 75/100 share of an adjustment amount. Unit: 円. -/
def adjustedAmount (amount : Nat) : Nat :=
  amount * adjustmentRateNumerator / adjustmentRateDenominator

end JapanTaxLaw.LocalAllocationTaxHeisei17Reading
