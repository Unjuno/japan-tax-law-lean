import JapanTaxLaw.TransCont94b8d46e65Spec

namespace JapanTaxLaw.TransCont94b8d46e65

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont94b8d46e65
