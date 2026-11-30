import JapanTaxLaw.TransCont241aaed786Spec

namespace JapanTaxLaw.TransCont241aaed786

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont241aaed786
