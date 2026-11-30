import JapanTaxLaw.TransCont181dc9b1d6Spec

namespace JapanTaxLaw.TransCont181dc9b1d6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont181dc9b1d6
