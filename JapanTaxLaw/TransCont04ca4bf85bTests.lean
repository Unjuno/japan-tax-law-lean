import JapanTaxLaw.TransCont04ca4bf85bSpec

namespace JapanTaxLaw.TransCont04ca4bf85b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont04ca4bf85b
