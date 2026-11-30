import JapanTaxLaw.TransContdb7b3cfd37Spec

namespace JapanTaxLaw.TransContdb7b3cfd37

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdb7b3cfd37
