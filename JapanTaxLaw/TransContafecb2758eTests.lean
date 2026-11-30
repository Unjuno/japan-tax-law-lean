import JapanTaxLaw.TransContafecb2758eSpec

namespace JapanTaxLaw.TransContafecb2758e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContafecb2758e
