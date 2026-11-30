import JapanTaxLaw.TransConte750016520Spec

namespace JapanTaxLaw.TransConte750016520

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte750016520
