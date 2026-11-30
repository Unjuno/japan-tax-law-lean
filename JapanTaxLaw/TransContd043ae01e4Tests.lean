import JapanTaxLaw.TransContd043ae01e4Spec

namespace JapanTaxLaw.TransContd043ae01e4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd043ae01e4
