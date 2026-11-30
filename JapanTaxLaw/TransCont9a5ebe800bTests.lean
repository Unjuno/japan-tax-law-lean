import JapanTaxLaw.TransCont9a5ebe800bSpec

namespace JapanTaxLaw.TransCont9a5ebe800b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9a5ebe800b
