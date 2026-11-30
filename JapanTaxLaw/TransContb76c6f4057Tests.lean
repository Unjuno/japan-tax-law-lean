import JapanTaxLaw.TransContb76c6f4057Spec

namespace JapanTaxLaw.TransContb76c6f4057

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb76c6f4057
