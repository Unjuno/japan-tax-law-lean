import JapanTaxLaw.TransCont6e9e83b26dSpec

namespace JapanTaxLaw.TransCont6e9e83b26d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6e9e83b26d
