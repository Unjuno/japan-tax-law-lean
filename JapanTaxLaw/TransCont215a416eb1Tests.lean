import JapanTaxLaw.TransCont215a416eb1Spec

namespace JapanTaxLaw.TransCont215a416eb1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont215a416eb1
