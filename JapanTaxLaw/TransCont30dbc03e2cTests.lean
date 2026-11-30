import JapanTaxLaw.TransCont30dbc03e2cSpec

namespace JapanTaxLaw.TransCont30dbc03e2c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont30dbc03e2c
