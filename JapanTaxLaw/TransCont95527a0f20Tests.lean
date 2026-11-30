import JapanTaxLaw.TransCont95527a0f20Spec

namespace JapanTaxLaw.TransCont95527a0f20

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont95527a0f20
