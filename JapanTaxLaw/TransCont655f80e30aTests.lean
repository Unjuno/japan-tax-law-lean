import JapanTaxLaw.TransCont655f80e30aSpec

namespace JapanTaxLaw.TransCont655f80e30a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont655f80e30a
