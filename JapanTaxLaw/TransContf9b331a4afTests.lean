import JapanTaxLaw.TransContf9b331a4afSpec

namespace JapanTaxLaw.TransContf9b331a4af

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf9b331a4af
