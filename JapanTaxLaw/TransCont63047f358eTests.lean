import JapanTaxLaw.TransCont63047f358eSpec

namespace JapanTaxLaw.TransCont63047f358e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont63047f358e
