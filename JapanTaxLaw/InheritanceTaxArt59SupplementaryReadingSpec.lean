import JapanTaxLaw.InheritanceTaxArt59SupplementaryReading

/-
# InheritanceTaxArt59SupplementaryReadingSpec — independent spec for 相続税法 附則59(5)

Law id: 325AC0000000073
Revision: 325AC0000000073_20260401_506AC0000000008
Normative unit: NORM|04b6d44ade06008d19d4905278267d4f840442fb0ec58c7d670137fd3aa14ac7

The implementation defines the reading by direct pattern matching on `Phrase`.
The independent spec reformulates it as nested boolean conditionals over
propositional equalities (a genuinely different formulation). The kernel
proves agreement for EVERY inhabitant of the finite `Phrase` type and for
arbitrary lists, not for a sample.

Properties: the substitution is idempotent and length-preserving; after the
reading no original target phrase remains. The spec contains no statutory
numeral: the source anchor is the full pinned sentence, checked verbatim
against 原文 outside Lean by the transcription audit.

Not modelled: the triggering condition, 同項 substantive rules, the arithmetic
inside the replaced strings, and other paragraphs.
-/

namespace JapanTaxLaw.InheritanceTaxArt59SupplementaryReading

open Phrase

/-- Independent spec: equality-predicate conditional, not pattern matching. -/
def specReading (p : Phrase) : Phrase :=
  if p == Phrase.itemOnePeriodMonths then Phrase.itemOnePeriod
  else if p == Phrase.itemOneAmountNet then Phrase.itemOneAmount
  else if p == Phrase.itemTwoInterestMonths then Phrase.itemTwoInterest
  else p

/-- Agreement for all inhabitants of the phrase type. -/
theorem spec_agrees (p : Phrase) : readingSubstitution p = specReading p := by
  cases p <;> rfl

/-- Agreement for arbitrary texts (universal over List). -/
theorem spec_text_agrees (text : List Phrase) :
    applyReading text = text.map specReading := by
  induction text with
  | nil => rfl
  | cons p ps ih => simp [applyReading, spec_agrees]

/-- The reading is idempotent for every phrase. -/
theorem reading_idempotent (p : Phrase) :
    readingSubstitution (readingSubstitution p) = readingSubstitution p := by
  cases p <;> rfl

/-- The reading never changes the length of a text. -/
theorem reading_preserves_length (text : List Phrase) :
    (applyReading text).length = text.length := by
  simp [applyReading]

/-- After the reading, no original substitution target remains. -/
theorem reading_clears_targets (text : List Phrase) :
    substitutionCount (applyReading text) = 0 := by
  induction text with
  | nil => rfl
  | cons p ps ih =>
      simp [substitutionCount, applyReading, isSubstitutionTarget] at ih ⊢
      cases p <;> simp [readingSubstitution, ih]

end JapanTaxLaw.InheritanceTaxArt59SupplementaryReading
