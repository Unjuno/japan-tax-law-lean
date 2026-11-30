import JapanTaxLaw.TransCont3e1a9a2c3aSpec

namespace JapanTaxLaw.TransCont3e1a9a2c3a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3e1a9a2c3a
