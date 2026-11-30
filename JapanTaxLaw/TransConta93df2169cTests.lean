import JapanTaxLaw.TransConta93df2169cSpec

namespace JapanTaxLaw.TransConta93df2169c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta93df2169c
