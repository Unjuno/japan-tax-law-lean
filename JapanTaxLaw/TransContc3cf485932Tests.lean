import JapanTaxLaw.TransContc3cf485932Spec

namespace JapanTaxLaw.TransContc3cf485932

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc3cf485932
