import JapanTaxLaw.TransCont54799d8f0dSpec

namespace JapanTaxLaw.TransCont54799d8f0d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont54799d8f0d
