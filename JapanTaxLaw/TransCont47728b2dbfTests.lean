import JapanTaxLaw.TransCont47728b2dbfSpec

namespace JapanTaxLaw.TransCont47728b2dbf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont47728b2dbf
