import JapanTaxLaw.PaymentCapFiftyPercent
import JapanTaxLaw.PaymentCapFiftyPercentSpec

/-
# PaymentCapFiftyPercentTests — law 328CO0000000407 art.31 但し書 の kernel-decided 検証

Pinned: law 328CO0000000407 / Article 31 proviso.
Coverage: 100/50 literals, 50% cross-multiplied boundary, impl/spec agreement.
-/

namespace JapanTaxLaw.PaymentCapFiftyPercent

example : percentBase = 100 := by decide
example : capPercent = 50 := by decide
example : withinCap 50 100 = true := by decide
example : withinCap 51 100 = false := by decide
example : withinCap 0 100 = true := by decide
example : withinCap 100 100 = false := by decide

example : percentBase = specBase := by decide
example : capPercent = specCap := by decide
example : withinCap 50 100 = specWithin 50 100 := by decide
example : withinCap 51 100 = specWithin 51 100 := by decide
example : withinCap 100 100 = specWithin 100 100 := by decide

end JapanTaxLaw.PaymentCapFiftyPercent
