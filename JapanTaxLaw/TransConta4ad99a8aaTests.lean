import JapanTaxLaw.TransConta4ad99a8aaSpec

namespace JapanTaxLaw.TransConta4ad99a8aa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta4ad99a8aa
