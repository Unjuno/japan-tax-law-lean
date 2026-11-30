import JapanTaxLaw.TransCont03b64b4ac0Spec

namespace JapanTaxLaw.TransCont03b64b4ac0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont03b64b4ac0
