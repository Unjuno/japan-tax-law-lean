import JapanTaxLaw.TransCont31523efa80Spec

namespace JapanTaxLaw.TransCont31523efa80

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont31523efa80
