import JapanTaxLaw.TransCont8f95c3fc7eSpec

namespace JapanTaxLaw.TransCont8f95c3fc7e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8f95c3fc7e
