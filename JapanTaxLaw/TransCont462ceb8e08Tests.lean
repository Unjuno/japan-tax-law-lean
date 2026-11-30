import JapanTaxLaw.TransCont462ceb8e08Spec

namespace JapanTaxLaw.TransCont462ceb8e08

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont462ceb8e08
