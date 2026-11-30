import JapanTaxLaw.TransContfa1c122c2aSpec

namespace JapanTaxLaw.TransContfa1c122c2a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfa1c122c2a
