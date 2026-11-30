import JapanTaxLaw.TransCont111b313cf9Spec

namespace JapanTaxLaw.TransCont111b313cf9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont111b313cf9
