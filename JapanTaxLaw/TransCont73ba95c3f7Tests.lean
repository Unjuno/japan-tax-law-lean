import JapanTaxLaw.TransCont73ba95c3f7Spec

namespace JapanTaxLaw.TransCont73ba95c3f7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont73ba95c3f7
