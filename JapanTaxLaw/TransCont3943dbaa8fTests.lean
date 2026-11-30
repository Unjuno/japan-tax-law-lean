import JapanTaxLaw.TransCont3943dbaa8fSpec

namespace JapanTaxLaw.TransCont3943dbaa8f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3943dbaa8f
