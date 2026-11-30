import JapanTaxLaw.TransContc97238dcdbSpec

namespace JapanTaxLaw.TransContc97238dcdb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc97238dcdb
