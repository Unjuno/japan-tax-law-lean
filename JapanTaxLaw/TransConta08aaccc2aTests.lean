import JapanTaxLaw.TransConta08aaccc2aSpec

namespace JapanTaxLaw.TransConta08aaccc2a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta08aaccc2a
