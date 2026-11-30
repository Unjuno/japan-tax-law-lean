import JapanTaxLaw.TransCont50c7f59969Spec

namespace JapanTaxLaw.TransCont50c7f59969

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont50c7f59969
