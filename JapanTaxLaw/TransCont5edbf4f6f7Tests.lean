import JapanTaxLaw.TransCont5edbf4f6f7Spec

namespace JapanTaxLaw.TransCont5edbf4f6f7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5edbf4f6f7
