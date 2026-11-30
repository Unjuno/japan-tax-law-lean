import JapanTaxLaw.TransContd6c51ff503Spec

namespace JapanTaxLaw.TransContd6c51ff503

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd6c51ff503
