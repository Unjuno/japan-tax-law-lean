import JapanTaxLaw.ZincWireCertificateIssuanceDeadline15
import JapanTaxLaw.ZincWireCertificateIssuanceDeadline15Spec

/-
# ZincWireCertificateIssuanceDeadline15Tests — 溶融亜鉛めっき鉄線証明書発給省令 2(4) の kernel-decided 検証

Pinned: law 504M60000400091 / revision 504M60000400091_20221208_000000000000000.
Coverage: 十五=15, inclusive boundary, pre-acceptance guard, impl/spec agreement.
-/

namespace JapanTaxLaw.ZincWireCertificateIssuanceDeadline15

example : dayLimit = 15 := by decide
example : within15 0 0 = true := by decide
example : within15 0 15 = true := by decide
example : within15 0 16 = false := by decide
example : within15 10 25 = true := by decide
example : within15 10 26 = false := by decide
example : within15 10 9 = false := by decide

example : dayLimit = specLimit := by decide
example : within15 0 15 = specWithin 0 15 := by decide
example : within15 0 16 = specWithin 0 16 := by decide
example : within15 10 25 = specWithin 10 25 := by decide
example : within15 10 9 = specWithin 10 9 := by decide

end JapanTaxLaw.ZincWireCertificateIssuanceDeadline15
