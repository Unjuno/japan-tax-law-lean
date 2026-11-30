import JapanTaxLaw.TransConta61d03c49aSpec

namespace JapanTaxLaw.TransConta61d03c49a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta61d03c49a
