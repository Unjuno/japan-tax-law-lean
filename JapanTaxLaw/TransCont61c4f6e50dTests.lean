import JapanTaxLaw.TransCont61c4f6e50dSpec

namespace JapanTaxLaw.TransCont61c4f6e50d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61c4f6e50d
