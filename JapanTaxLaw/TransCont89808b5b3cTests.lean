import JapanTaxLaw.TransCont89808b5b3cSpec

namespace JapanTaxLaw.TransCont89808b5b3c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont89808b5b3c
