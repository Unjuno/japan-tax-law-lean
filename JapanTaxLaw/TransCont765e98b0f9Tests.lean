import JapanTaxLaw.TransCont765e98b0f9Spec

namespace JapanTaxLaw.TransCont765e98b0f9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont765e98b0f9
