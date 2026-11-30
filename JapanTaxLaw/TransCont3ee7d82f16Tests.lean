import JapanTaxLaw.TransCont3ee7d82f16Spec

namespace JapanTaxLaw.TransCont3ee7d82f16

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3ee7d82f16
