import JapanTaxLaw.TransContc88b9e3cadSpec

namespace JapanTaxLaw.TransContc88b9e3cad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc88b9e3cad
