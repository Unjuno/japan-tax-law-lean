import JapanTaxLaw.TransContaa59e46c0dSpec

namespace JapanTaxLaw.TransContaa59e46c0d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaa59e46c0d
