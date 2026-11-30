import JapanTaxLaw.TransCont774d7abd8bSpec

namespace JapanTaxLaw.TransCont774d7abd8b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont774d7abd8b
