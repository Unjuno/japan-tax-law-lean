import JapanTaxLaw.TransConted9bd2c07bSpec

namespace JapanTaxLaw.TransConted9bd2c07b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConted9bd2c07b
