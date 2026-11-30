import JapanTaxLaw.TransConta8260570dfSpec

namespace JapanTaxLaw.TransConta8260570df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta8260570df
