import JapanTaxLaw.TransConta25f40daefSpec

namespace JapanTaxLaw.TransConta25f40daef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta25f40daef
