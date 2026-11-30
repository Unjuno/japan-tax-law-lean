import JapanTaxLaw.TransContf8a7c25a43Spec

namespace JapanTaxLaw.TransContf8a7c25a43

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf8a7c25a43
