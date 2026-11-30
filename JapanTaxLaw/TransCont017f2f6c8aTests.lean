import JapanTaxLaw.TransCont017f2f6c8aSpec

namespace JapanTaxLaw.TransCont017f2f6c8a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont017f2f6c8a
