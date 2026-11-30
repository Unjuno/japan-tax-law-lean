import JapanTaxLaw.TransCont80acc639f9Spec

namespace JapanTaxLaw.TransCont80acc639f9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont80acc639f9
