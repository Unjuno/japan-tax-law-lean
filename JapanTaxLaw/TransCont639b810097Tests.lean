import JapanTaxLaw.TransCont639b810097Spec

namespace JapanTaxLaw.TransCont639b810097

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont639b810097
