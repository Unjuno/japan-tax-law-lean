import JapanTaxLaw.TransCont763d4c8ae6Spec

namespace JapanTaxLaw.TransCont763d4c8ae6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont763d4c8ae6
