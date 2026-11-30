import JapanTaxLaw.TransContfac738e895Spec

namespace JapanTaxLaw.TransContfac738e895

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfac738e895
