import JapanTaxLaw.TransCont61de717b5eSpec

namespace JapanTaxLaw.TransCont61de717b5e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61de717b5e
