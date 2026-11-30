import JapanTaxLaw.TransCont59762d23f3Spec

namespace JapanTaxLaw.TransCont59762d23f3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont59762d23f3
