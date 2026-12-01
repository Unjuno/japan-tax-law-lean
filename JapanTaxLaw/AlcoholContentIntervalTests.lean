import JapanTaxLaw.AlcoholContentIntervalSpec

/-! Kernel-decided boundary examples for 酒税法施行令 art.13. -/
namespace JapanTaxLaw.AlcoholContentInterval

example : inAlcoholRange 36 := by decide
example : inAlcoholRange 45 := by decide
example : inAlcoholRange 40 := by decide
example : ¬ inAlcoholRange 35 := by decide
example : ¬ inAlcoholRange 46 := by decide
example : specInRange 36 := by decide
example : specInRange 36 ↔ inAlcoholRange 36 := agreeRange 36
example : specInRange 45 ↔ inAlcoholRange 45 := agreeRange 45
example : specInRange 35 ↔ inAlcoholRange 35 := agreeRange 35
example : specInRange 46 ↔ inAlcoholRange 46 := agreeRange 46

end JapanTaxLaw.AlcoholContentInterval
