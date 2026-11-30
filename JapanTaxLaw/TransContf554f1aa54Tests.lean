import JapanTaxLaw.TransContf554f1aa54Spec

namespace JapanTaxLaw.TransContf554f1aa54

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf554f1aa54
