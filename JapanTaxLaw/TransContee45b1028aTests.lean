import JapanTaxLaw.TransContee45b1028aSpec

namespace JapanTaxLaw.TransContee45b1028a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee45b1028a
