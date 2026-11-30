import JapanTaxLaw.TransCont846c5463f5Spec

namespace JapanTaxLaw.TransCont846c5463f5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont846c5463f5
