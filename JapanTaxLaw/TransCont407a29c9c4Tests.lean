import JapanTaxLaw.TransCont407a29c9c4Spec

namespace JapanTaxLaw.TransCont407a29c9c4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont407a29c9c4
