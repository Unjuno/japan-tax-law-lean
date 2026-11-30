import JapanTaxLaw.TransCont13b55ef3b7Spec

namespace JapanTaxLaw.TransCont13b55ef3b7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont13b55ef3b7
