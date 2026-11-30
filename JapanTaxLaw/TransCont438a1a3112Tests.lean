import JapanTaxLaw.TransCont438a1a3112Spec

namespace JapanTaxLaw.TransCont438a1a3112

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont438a1a3112
