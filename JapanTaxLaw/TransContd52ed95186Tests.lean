import JapanTaxLaw.TransContd52ed95186Spec

namespace JapanTaxLaw.TransContd52ed95186

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd52ed95186
