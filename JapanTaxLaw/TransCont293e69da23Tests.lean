import JapanTaxLaw.TransCont293e69da23Spec

namespace JapanTaxLaw.TransCont293e69da23

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont293e69da23
