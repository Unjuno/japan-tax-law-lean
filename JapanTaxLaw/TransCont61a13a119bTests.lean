import JapanTaxLaw.TransCont61a13a119bSpec

namespace JapanTaxLaw.TransCont61a13a119b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61a13a119b
