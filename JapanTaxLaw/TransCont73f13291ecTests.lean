import JapanTaxLaw.TransCont73f13291ecSpec

namespace JapanTaxLaw.TransCont73f13291ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont73f13291ec
