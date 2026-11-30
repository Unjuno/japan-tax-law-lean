import JapanTaxLaw.TransCont02db00e8f8Spec

namespace JapanTaxLaw.TransCont02db00e8f8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont02db00e8f8
