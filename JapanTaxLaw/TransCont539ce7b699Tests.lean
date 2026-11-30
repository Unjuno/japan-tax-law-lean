import JapanTaxLaw.TransCont539ce7b699Spec

namespace JapanTaxLaw.TransCont539ce7b699

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont539ce7b699
