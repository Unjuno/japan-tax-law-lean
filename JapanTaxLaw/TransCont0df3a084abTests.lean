import JapanTaxLaw.TransCont0df3a084abSpec

namespace JapanTaxLaw.TransCont0df3a084ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0df3a084ab
