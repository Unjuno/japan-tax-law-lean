import JapanTaxLaw.TransCont417fd3d94cSpec

namespace JapanTaxLaw.TransCont417fd3d94c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont417fd3d94c
