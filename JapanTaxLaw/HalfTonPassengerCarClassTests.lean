import JapanTaxLaw.HalfTonPassengerCarClassSpec

/-! Kernel-decided boundary examples for 災害特別交付税政令 art.7 イ(1). -/
namespace JapanTaxLaw.HalfTonPassengerCarClass

example : atMostHalfTon 0 := by decide
example : atMostHalfTon 5 := by decide
example : ¬ atMostHalfTon 6 := by decide
example : ¬ atMostHalfTon 50 := by decide
example : specAtMostHalfTon 5 := by decide
example : specAtMostHalfTon 5 ↔ atMostHalfTon 5 := agreeAtMostHalfTon 5
example : specAtMostHalfTon 6 ↔ atMostHalfTon 6 := agreeAtMostHalfTon 6

end JapanTaxLaw.HalfTonPassengerCarClass
