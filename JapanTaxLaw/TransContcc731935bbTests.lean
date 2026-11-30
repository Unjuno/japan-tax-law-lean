import JapanTaxLaw.TransContcc731935bbSpec

namespace JapanTaxLaw.TransContcc731935bb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcc731935bb
