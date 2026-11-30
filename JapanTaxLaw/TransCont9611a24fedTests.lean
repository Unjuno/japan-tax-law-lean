import JapanTaxLaw.TransCont9611a24fedSpec

namespace JapanTaxLaw.TransCont9611a24fed

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9611a24fed
