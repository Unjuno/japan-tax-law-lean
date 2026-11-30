import JapanTaxLaw.TransCont0b9f8b7ccfSpec

namespace JapanTaxLaw.TransCont0b9f8b7ccf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0b9f8b7ccf
