import JapanTaxLaw.TransCont0d4fc9ea15Spec

namespace JapanTaxLaw.TransCont0d4fc9ea15

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0d4fc9ea15
