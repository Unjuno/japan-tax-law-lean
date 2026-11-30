import JapanTaxLaw.TransContdeabbf4ef6Spec

namespace JapanTaxLaw.TransContdeabbf4ef6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdeabbf4ef6
