import JapanTaxLaw.TransCont21f985f524Spec

namespace JapanTaxLaw.TransCont21f985f524

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont21f985f524
