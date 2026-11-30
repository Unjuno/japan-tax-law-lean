import JapanTaxLaw.TransCont65bf7782a5Spec

namespace JapanTaxLaw.TransCont65bf7782a5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont65bf7782a5
