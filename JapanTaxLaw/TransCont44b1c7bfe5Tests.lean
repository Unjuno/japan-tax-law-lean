import JapanTaxLaw.TransCont44b1c7bfe5Spec

namespace JapanTaxLaw.TransCont44b1c7bfe5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont44b1c7bfe5
