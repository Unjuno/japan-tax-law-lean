import JapanTaxLaw.TransConta6da711b1aSpec

namespace JapanTaxLaw.TransConta6da711b1a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta6da711b1a
