import JapanTaxLaw.TransCont70d4ce668bSpec

namespace JapanTaxLaw.TransCont70d4ce668b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont70d4ce668b
