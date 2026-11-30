import JapanTaxLaw.TransCont66616dfcdaSpec

namespace JapanTaxLaw.TransCont66616dfcda

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont66616dfcda
