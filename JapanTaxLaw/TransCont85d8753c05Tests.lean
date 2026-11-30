import JapanTaxLaw.TransCont85d8753c05Spec

namespace JapanTaxLaw.TransCont85d8753c05

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont85d8753c05
