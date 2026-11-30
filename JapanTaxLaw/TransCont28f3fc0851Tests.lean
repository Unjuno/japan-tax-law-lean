import JapanTaxLaw.TransCont28f3fc0851Spec

namespace JapanTaxLaw.TransCont28f3fc0851

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont28f3fc0851
