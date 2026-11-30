import JapanTaxLaw.TransCont3aed7d9f6aSpec

namespace JapanTaxLaw.TransCont3aed7d9f6a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3aed7d9f6a
