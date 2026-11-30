import JapanTaxLaw.TransContad6802420bSpec

namespace JapanTaxLaw.TransContad6802420b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContad6802420b
