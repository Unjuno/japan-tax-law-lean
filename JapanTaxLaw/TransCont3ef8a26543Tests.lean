import JapanTaxLaw.TransCont3ef8a26543Spec

namespace JapanTaxLaw.TransCont3ef8a26543

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3ef8a26543
