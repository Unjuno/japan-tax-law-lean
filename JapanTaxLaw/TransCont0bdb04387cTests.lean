import JapanTaxLaw.TransCont0bdb04387cSpec

namespace JapanTaxLaw.TransCont0bdb04387c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0bdb04387c
