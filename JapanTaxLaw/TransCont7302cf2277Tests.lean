import JapanTaxLaw.TransCont7302cf2277Spec

namespace JapanTaxLaw.TransCont7302cf2277

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7302cf2277
