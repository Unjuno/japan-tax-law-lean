import JapanTaxLaw.TransContd54d167889Spec

namespace JapanTaxLaw.TransContd54d167889

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd54d167889
