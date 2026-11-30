import JapanTaxLaw.TransCont0619a09fbbSpec

namespace JapanTaxLaw.TransCont0619a09fbb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0619a09fbb
