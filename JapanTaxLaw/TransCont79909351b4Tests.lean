import JapanTaxLaw.TransCont79909351b4Spec

namespace JapanTaxLaw.TransCont79909351b4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont79909351b4
