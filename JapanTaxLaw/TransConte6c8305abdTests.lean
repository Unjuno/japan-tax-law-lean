import JapanTaxLaw.TransConte6c8305abdSpec

namespace JapanTaxLaw.TransConte6c8305abd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte6c8305abd
