import JapanTaxLaw.TransCont75bd1ebb05Spec

namespace JapanTaxLaw.TransCont75bd1ebb05

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont75bd1ebb05
