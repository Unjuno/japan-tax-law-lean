import JapanTaxLaw.TransCont6c88d23ce4Spec

namespace JapanTaxLaw.TransCont6c88d23ce4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6c88d23ce4
