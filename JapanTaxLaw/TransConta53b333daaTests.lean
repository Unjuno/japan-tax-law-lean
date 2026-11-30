import JapanTaxLaw.TransConta53b333daaSpec

namespace JapanTaxLaw.TransConta53b333daa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta53b333daa
