import JapanTaxLaw.TransCont105c39300bSpec

namespace JapanTaxLaw.TransCont105c39300b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont105c39300b
