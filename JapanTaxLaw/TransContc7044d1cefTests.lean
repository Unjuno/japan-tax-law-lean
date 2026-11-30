import JapanTaxLaw.TransContc7044d1cefSpec

namespace JapanTaxLaw.TransContc7044d1cef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc7044d1cef
