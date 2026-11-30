import JapanTaxLaw.TransCont5addf64b07Spec

namespace JapanTaxLaw.TransCont5addf64b07

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5addf64b07
