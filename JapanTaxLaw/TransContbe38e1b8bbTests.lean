import JapanTaxLaw.TransContbe38e1b8bbSpec

namespace JapanTaxLaw.TransContbe38e1b8bb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbe38e1b8bb
