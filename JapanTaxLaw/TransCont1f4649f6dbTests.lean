import JapanTaxLaw.TransCont1f4649f6dbSpec

namespace JapanTaxLaw.TransCont1f4649f6db

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1f4649f6db
