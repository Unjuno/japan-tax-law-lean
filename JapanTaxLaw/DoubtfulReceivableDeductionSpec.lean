import JapanTaxLaw.DoubtfulReceivableDeduction

/-!
Pinned source: `data/raw/326M50000040055_20260901_506M60000040025.law.json`
Law id: `326M50000040055`
Revision: `326M50000040055_20260901_506M60000040025`
Statutory article: 第22条の3
Normative unit: NORM|c3dacd3db5c9f63fae773108a4cdda6eb8f5260a13360ced3417a28b7a17ed35
Source sentence (Paragraph 6): 取立不能のおそれのある債権については、事業年度の末日においてその時に取り立てることができないと見込まれる額を控除しなければならない。

Independent spec: explicit conditional `if estimate <= receivable then ... else 0`.
The only bridge is the universal kernel-checked omega theorem `agreeBookedAmount`. -/
namespace JapanTaxLaw.DoubtfulReceivableDeduction

def specBooked (receivable estimate : Nat) : Nat :=
  if estimate <= receivable then receivable - estimate else 0

theorem agreeBookedAmount (receivable estimate : Nat) :
    specBooked receivable estimate = bookedAmount receivable estimate := by
  unfold specBooked bookedAmount
  by_cases h : estimate <= receivable
  · simp [h]
  · have hgt : receivable < estimate := Nat.lt_of_not_ge h
    simp [h]
    omega

end JapanTaxLaw.DoubtfulReceivableDeduction
