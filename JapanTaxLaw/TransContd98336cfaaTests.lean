import JapanTaxLaw.TransContd98336cfaaSpec

namespace JapanTaxLaw.TransContd98336cfaa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd98336cfaa
