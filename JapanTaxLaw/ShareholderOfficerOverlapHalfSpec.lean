import JapanTaxLaw.ShareholderOfficerOverlapHalf

/-
# ShareholderOfficerOverlapHalfSpec — 地方交付税法施行令 31 の独立定式

Pinned: law 325CO0000000071, Article 31; needle 「…役員の二分の一以上又は
代表する権限を有する役員が…兼務している者…であること」.

Independent restatement: at least half the officers overlap, OR a
representative-authority officer overlaps. Cross-multiplied comparison.
Agreement is a separate bridge.
-/

namespace JapanTaxLaw.ShareholderOfficerOverlapHalf

/-- 独立定式: 分母 2。 -/
def specDen : Nat := 2

/-- 独立定式: 分子 1。 -/
def specNum : Nat := 1

/-- 独立定式: 2*overlap >= 1*officers。 -/
def specOverlap (officers overlapping : Nat) : Bool :=
  specDen * overlapping >= specNum * officers

/-- 独立定式: OR 結合。 -/
def specQualifies (officers overlapping : Nat) (rep : Bool) : Bool :=
  specOverlap officers overlapping || rep

theorem agreeDen : fractionDenominator = specDen := by rfl
theorem agreeNum : fractionNumerator = specNum := by rfl

theorem agreeOverlap (o v : Nat) :
    overlapHalf o v = specOverlap o v := by
  unfold overlapHalf specOverlap
  rw [agreeDen, agreeNum]

theorem agreeQualifies (o v : Nat) (rep : Bool) :
    qualifies o v rep = specQualifies o v rep := by
  unfold qualifies specQualifies
  rw [agreeOverlap]

example : specOverlap 2 1 = true := by decide
example : specQualifies 2 0 true = true := by decide

end JapanTaxLaw.ShareholderOfficerOverlapHalf
