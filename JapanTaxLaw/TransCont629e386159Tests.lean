import JapanTaxLaw.TransCont629e386159Spec

namespace JapanTaxLaw.TransCont629e386159

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont629e386159
