import JapanTaxLaw.TransConta07c35126cSpec

namespace JapanTaxLaw.TransConta07c35126c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta07c35126c
