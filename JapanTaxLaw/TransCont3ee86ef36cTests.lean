import JapanTaxLaw.TransCont3ee86ef36cSpec

namespace JapanTaxLaw.TransCont3ee86ef36c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3ee86ef36c
