import JapanTaxLaw.TransCont6c48ac9373Spec

namespace JapanTaxLaw.TransCont6c48ac9373

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6c48ac9373
