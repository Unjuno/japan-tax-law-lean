import Std
import JapanTaxLaw.TaxFinance

/-!
# IndirectShareRatioArt39_2 — 国税通則法施行令 art.39の2(2)

Pinned source: law 337CO0000000135, revision
337CO0000000135_20260401_507CO0000000126, effective 2026-04-01.
Raw snapshot: `data/raw/337CO0000000135_20260401_507CO0000000126.law.json`
SHA-256: `d43732150ecbf2b0e12426c5a3b0289921be919480ddda742a9650cbd13986af`.
Source path: `LawBody[3]/MainProvision/MainProvision[9]/Article:39_2/Article#39_2/Paragraph#2/ParagraphSentence/Sentence#1`.
Normative ID: `NORM|230674f6f0a508eb34dfe01e6c65eba91541cc08dc583b35ff18351be914b60a`.

The selected clause adds the direct holding ratio and the indirect holding
ratio, then tests whether the total is at least one half. Ratios are exact
integer numerator/positive-denominator pairs. The indirect ratio and ownership
facts are caller-established inputs.

Scope: only the exact direct-ratio representation and paragraph 2's addition /
50% threshold. Paragraph 3's derivation of indirect ownership, legal
attribution of ownership chains, company/share facts, and broader related-party
rules in paragraphs 1 and 4 are not modeled. Legal review remains
`LEGAL_REVIEW_PENDING`.
-/

namespace JapanTaxLaw.IndirectShareRatioArt39_2

/-- An exact non-negative ratio with an explicitly positive denominator. -/
structure ShareRatio where
  numerator : Nat
  denominator : Nat
  denominatorPositive : 0 < denominator
  deriving DecidableEq, Repr

/-- Direct holding ratio: shares or contribution amount held / issued total.
The caller supplies proof that the issued total is positive. -/
def directOwnershipRatio (held issued : Nat) (issuedPositive : 0 < issued) : ShareRatio :=
  ⟨held, issued, issuedPositive⟩

/-- Numerator after adding two exact ratios with a common denominator. -/
def combinedOwnershipNumerator (direct indirect : ShareRatio) : Nat :=
  direct.numerator * indirect.denominator +
    indirect.numerator * direct.denominator

/-- Positive common denominator after adding the two ratios. -/
def combinedOwnershipDenominator (direct indirect : ShareRatio) : Nat :=
  direct.denominator * indirect.denominator

/-- Inclusive 50% threshold, compared by exact cross multiplication. -/
def reachesFiftyPercent (direct indirect : ShareRatio) : Bool :=
  decide (2 * combinedOwnershipNumerator direct indirect ≥
    combinedOwnershipDenominator direct indirect)

theorem combined_denominator_positive (direct indirect : ShareRatio) :
    0 < combinedOwnershipDenominator direct indirect :=
  Nat.mul_pos direct.denominatorPositive indirect.denominatorPositive

theorem threshold_is_inclusive (direct indirect : ShareRatio) :
    reachesFiftyPercent direct indirect = true ↔
      2 * combinedOwnershipNumerator direct indirect ≥
        combinedOwnershipDenominator direct indirect := by
  by_cases h : 2 * combinedOwnershipNumerator direct indirect ≥
      combinedOwnershipDenominator direct indirect <;>
    simp [reachesFiftyPercent, h]

end JapanTaxLaw.IndirectShareRatioArt39_2
