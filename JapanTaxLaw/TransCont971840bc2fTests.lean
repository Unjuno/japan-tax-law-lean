import JapanTaxLaw.TransCont971840bc2fSpec

namespace JapanTaxLaw.TransCont971840bc2f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont971840bc2f
