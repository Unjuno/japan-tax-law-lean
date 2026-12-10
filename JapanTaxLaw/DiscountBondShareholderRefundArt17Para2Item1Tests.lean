import JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1Spec

namespace JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1

example : tenPercentDenominator = 10 := by decide
example : refundAmount 20 100 40 1 2 (by decide) (by decide) (by decide) =
    ⟨4000, 2000, by decide⟩ := by decide
example : refundAmount 20 100 40 1 1 (by decide) (by decide) (by decide) =
    ⟨4000, 1000, by decide⟩ := by decide
example : refundAmount 20 100 40 0 3 (by decide) (by decide) (by decide) =
    ⟨0, 3000, by decide⟩ := by decide

example (w t s p d : Nat) (ht : 0 < t) (hd : 0 < d) (hp : p ≤ d) :
    refundAmount w t s p d ht hd hp = specRefundAmount w t s p d ht hd hp :=
  implementation_matches_spec w t s p d ht hd hp

end JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1
