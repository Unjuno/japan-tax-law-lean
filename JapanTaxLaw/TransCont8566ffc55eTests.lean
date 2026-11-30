import JapanTaxLaw.TransCont8566ffc55eSpec

namespace JapanTaxLaw.TransCont8566ffc55e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8566ffc55e
