import JapanTaxLaw.TransContff5208d798Spec

namespace JapanTaxLaw.TransContff5208d798

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContff5208d798
