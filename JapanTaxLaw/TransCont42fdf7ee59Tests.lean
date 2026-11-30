import JapanTaxLaw.TransCont42fdf7ee59Spec

namespace JapanTaxLaw.TransCont42fdf7ee59

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont42fdf7ee59
