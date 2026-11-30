import JapanTaxLaw.TransContc3aa3a47ceSpec

namespace JapanTaxLaw.TransContc3aa3a47ce

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc3aa3a47ce
