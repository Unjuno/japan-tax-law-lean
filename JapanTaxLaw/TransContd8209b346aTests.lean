import JapanTaxLaw.TransContd8209b346aSpec

namespace JapanTaxLaw.TransContd8209b346a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd8209b346a
