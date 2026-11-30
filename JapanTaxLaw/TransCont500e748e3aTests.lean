import JapanTaxLaw.TransCont500e748e3aSpec

namespace JapanTaxLaw.TransCont500e748e3a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont500e748e3a
