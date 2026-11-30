import JapanTaxLaw.TransContbdc1b592eeSpec

namespace JapanTaxLaw.TransContbdc1b592ee

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbdc1b592ee
