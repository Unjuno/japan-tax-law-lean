import JapanTaxLaw.TransCont0c2c05ca9bSpec

namespace JapanTaxLaw.TransCont0c2c05ca9b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0c2c05ca9b
