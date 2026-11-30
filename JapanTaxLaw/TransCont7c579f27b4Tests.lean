import JapanTaxLaw.TransCont7c579f27b4Spec

namespace JapanTaxLaw.TransCont7c579f27b4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7c579f27b4
