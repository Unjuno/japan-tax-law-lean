import JapanTaxLaw.TransCont961e014317Spec

namespace JapanTaxLaw.TransCont961e014317

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont961e014317
