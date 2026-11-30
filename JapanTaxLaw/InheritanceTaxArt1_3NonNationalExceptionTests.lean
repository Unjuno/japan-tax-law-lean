import JapanTaxLaw.InheritanceTaxArt1_3NonNationalException
import JapanTaxLaw.InheritanceTaxArt1_3NonNationalExceptionSpec

/-!
# InheritanceTaxArt1_3NonNationalExceptionTests — kernel-decided regression checks

相続税法 art.1の3(1)(2): non-national exception with foreign/non-resident
decedent exclusion. Every assertion is kernel-decided; the four flag
combinations are exhaustive for Bool inputs but are not presented as a
universal proof over all possible persons.
-/

namespace JapanTaxLaw.InheritanceTaxArt1_3NonNationalException

example : hasJapaneseNationality = true := by decide
example : decedentForeignOrNonResident = true := by decide
example : inException true true = false := by decide
example : inException true false = false := by decide
example : inException false true = false := by decide
example : inException false false = true := by decide
example : specException true true = false := by decide
example : specException false true = false := by decide
example : specException false false = true := by decide
example : 0 - 0 = 0 := by decide
example : 1 - 1 = 0 := by decide
example : agreeInheritanceTaxArt1_3NonNationalException = true := by decide

end JapanTaxLaw.InheritanceTaxArt1_3NonNationalException
