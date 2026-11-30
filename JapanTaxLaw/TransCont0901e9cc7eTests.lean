import JapanTaxLaw.TransCont0901e9cc7eSpec

namespace JapanTaxLaw.TransCont0901e9cc7e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0901e9cc7e
