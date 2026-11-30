import JapanTaxLaw.TransCont6490ff6672Spec

namespace JapanTaxLaw.TransCont6490ff6672

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6490ff6672
