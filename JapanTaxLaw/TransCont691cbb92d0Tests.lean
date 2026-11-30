import JapanTaxLaw.TransCont691cbb92d0Spec

namespace JapanTaxLaw.TransCont691cbb92d0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont691cbb92d0
