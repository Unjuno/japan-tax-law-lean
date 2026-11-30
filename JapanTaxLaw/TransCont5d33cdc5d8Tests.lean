import JapanTaxLaw.TransCont5d33cdc5d8Spec

namespace JapanTaxLaw.TransCont5d33cdc5d8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5d33cdc5d8
