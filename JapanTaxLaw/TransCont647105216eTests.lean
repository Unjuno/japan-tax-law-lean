import JapanTaxLaw.TransCont647105216eSpec

namespace JapanTaxLaw.TransCont647105216e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont647105216e
