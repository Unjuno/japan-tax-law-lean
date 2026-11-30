import JapanTaxLaw.TransCont7593943d34Spec

namespace JapanTaxLaw.TransCont7593943d34

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7593943d34
