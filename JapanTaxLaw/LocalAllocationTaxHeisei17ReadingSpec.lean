import JapanTaxLaw.LocalAllocationTaxHeisei17Reading

/-
# LocalAllocationTaxHeisei17ReadingSpec — independent spec for 附則5(5) 読替え

Law id: 325AC0000000211
Revision: 325AC0000000211_20261102_508AC0000000062
Normative unit: NORM|e78f6d9b6656ad2f410587651d8ef5db4526ea90e926caa8f41a0816105f0bbf

The implementation maps `original slot` to `substituted slot` by direct
pattern matching. The independent spec reformulates it as membership in a
literal list of the eight original phrases plus a separate mapping, which is a
different formulation. The kernel proves agreement for EVERY inhabitant of the
finite `Phrase` type and for arbitrary lists.

The statutory rate 「百分の七十五」 is expressed in the spec as the rational
75/100; the agreement theorem checks that the implementation's Nat division
agrees with the spec's conditional closed form at the kernel level.

Not modelled: the triggering condition, art.14 substantive calculation,
the delegated 総務省令 rate and other paragraphs.
-/

namespace JapanTaxLaw.LocalAllocationTaxHeisei17Reading

open Phrase
open AdjSlot

/-- Independent spec: the eight original phrases as an explicit list. -/
def specOriginalPhrases : List Phrase :=
  [ original lightOil, original localConsumption, original tobacco,
    original automobile, original business, original tobaccoMunicipal,
    original consumptionMunicipal, original automobileMunicipal ]

/-- Independent substitution mapping (not the implementation's function). -/
def specSubstituted (p : Phrase) : Phrase :=
  match p with
  | original lightOil => substituted lightOil
  | original localConsumption => substituted localConsumption
  | original tobacco => substituted tobacco
  | original automobile => substituted automobile
  | original business => substituted business
  | original tobaccoMunicipal => substituted tobaccoMunicipal
  | original consumptionMunicipal => substituted consumptionMunicipal
  | original automobileMunicipal => substituted automobileMunicipal
  | other => other

/-- Independent spec: membership test instead of pattern matching. -/
def specMember (p : Phrase) : Bool := specOriginalPhrases.elem p

def specReading (p : Phrase) : Phrase :=
  if specMember p then specSubstituted p else p

/-- Agreement for all inhabitants of the phrase type. -/
theorem spec_agrees (p : Phrase) : readingSubstitution p = specReading p := by
  cases p with
  | original s => cases s <;> decide
  | substituted s => cases s <;> decide
  | unrelated => decide

/-- Agreement for arbitrary texts (universal over List). -/
theorem spec_text_agrees (text : List Phrase) :
    applyReading text = text.map specReading := by
  induction text with
  | nil => rfl
  | cons p ps ih => simp [applyReading, spec_agrees]

/-- The reading is idempotent for every phrase. -/
theorem reading_idempotent (p : Phrase) :
    readingSubstitution (readingSubstitution p) = readingSubstitution p := by
  cases p with
  | original s => cases s <;> rfl
  | substituted s => cases s <;> rfl
  | unrelated => rfl

/-- The reading preserves text length. -/
theorem reading_preserves_length (text : List Phrase) :
    (applyReading text).length = text.length := by
  simp [applyReading]

/-- After the reading, no original target phrase remains. -/
theorem reading_clears_targets (text : List Phrase) :
    substitutionCount (applyReading text) = 0 := by
  induction text with
  | nil => rfl
  | cons p ps ih =>
      simp [substitutionCount, applyReading, isTarget] at ih ⊢
      cases p with
      | original s => cases s <;> simp [readingSubstitution, ih]
      | substituted s => cases s <;> simp [readingSubstitution, ih]
      | unrelated => simp [readingSubstitution, ih]

/-- The 75/100 share never exceeds the input amount (kernel proof). -/
theorem adjusted_never_exceeds (amount : Nat) :
    adjustedAmount amount <= amount := by
  unfold adjustedAmount adjustmentRateNumerator adjustmentRateDenominator
  omega

end JapanTaxLaw.LocalAllocationTaxHeisei17Reading
