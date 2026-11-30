import JapanTaxLaw.TransCont11e2d1c18aSpec

namespace JapanTaxLaw.TransCont11e2d1c18a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11e2d1c18a
