import JapanTaxLaw.TransConta82f345adfSpec

namespace JapanTaxLaw.TransConta82f345adf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta82f345adf
