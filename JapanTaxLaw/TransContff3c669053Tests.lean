import JapanTaxLaw.TransContff3c669053Spec

namespace JapanTaxLaw.TransContff3c669053

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContff3c669053
