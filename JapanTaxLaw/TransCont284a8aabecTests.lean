import JapanTaxLaw.TransCont284a8aabecSpec

namespace JapanTaxLaw.TransCont284a8aabec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont284a8aabec
