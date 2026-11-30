import JapanTaxLaw.TransCont912a570e7cSpec

namespace JapanTaxLaw.TransCont912a570e7c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont912a570e7c
