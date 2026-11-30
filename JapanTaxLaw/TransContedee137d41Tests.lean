import JapanTaxLaw.TransContedee137d41Spec

namespace JapanTaxLaw.TransContedee137d41

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContedee137d41
