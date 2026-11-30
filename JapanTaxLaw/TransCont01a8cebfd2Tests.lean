import JapanTaxLaw.TransCont01a8cebfd2Spec

namespace JapanTaxLaw.TransCont01a8cebfd2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont01a8cebfd2
