import JapanTaxLaw.TransCont87e37fe44fSpec

namespace JapanTaxLaw.TransCont87e37fe44f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont87e37fe44f
