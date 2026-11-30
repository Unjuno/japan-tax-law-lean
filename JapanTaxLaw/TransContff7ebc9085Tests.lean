import JapanTaxLaw.TransContff7ebc9085Spec

namespace JapanTaxLaw.TransContff7ebc9085

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContff7ebc9085
