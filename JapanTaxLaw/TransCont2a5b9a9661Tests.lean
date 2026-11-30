import JapanTaxLaw.TransCont2a5b9a9661Spec

namespace JapanTaxLaw.TransCont2a5b9a9661

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2a5b9a9661
