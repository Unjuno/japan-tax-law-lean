import JapanTaxLaw.TransCont2af38478d4Spec

namespace JapanTaxLaw.TransCont2af38478d4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2af38478d4
