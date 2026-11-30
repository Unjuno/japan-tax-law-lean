import JapanTaxLaw.TransCont36e9a3995bSpec

namespace JapanTaxLaw.TransCont36e9a3995b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont36e9a3995b
