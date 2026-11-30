import JapanTaxLaw.TransContbfa3f54bdbSpec

namespace JapanTaxLaw.TransContbfa3f54bdb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbfa3f54bdb
