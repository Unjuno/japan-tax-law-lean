import JapanTaxLaw.TransCont1aa96cec34Spec

namespace JapanTaxLaw.TransCont1aa96cec34

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1aa96cec34
