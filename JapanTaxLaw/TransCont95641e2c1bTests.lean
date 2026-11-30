import JapanTaxLaw.TransCont95641e2c1bSpec

namespace JapanTaxLaw.TransCont95641e2c1b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont95641e2c1b
