import JapanTaxLaw.TransConte735e5337eSpec

namespace JapanTaxLaw.TransConte735e5337e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte735e5337e
