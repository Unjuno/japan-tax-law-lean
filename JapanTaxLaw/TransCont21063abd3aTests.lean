import JapanTaxLaw.TransCont21063abd3aSpec

namespace JapanTaxLaw.TransCont21063abd3a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont21063abd3a
