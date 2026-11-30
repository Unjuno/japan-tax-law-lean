import JapanTaxLaw.TransConta4d2a3ac8dSpec

namespace JapanTaxLaw.TransConta4d2a3ac8d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta4d2a3ac8d
