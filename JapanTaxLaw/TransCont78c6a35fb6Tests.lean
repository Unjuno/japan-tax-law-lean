import JapanTaxLaw.TransCont78c6a35fb6Spec

namespace JapanTaxLaw.TransCont78c6a35fb6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont78c6a35fb6
