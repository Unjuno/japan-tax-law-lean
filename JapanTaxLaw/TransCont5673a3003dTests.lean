import JapanTaxLaw.TransCont5673a3003dSpec

namespace JapanTaxLaw.TransCont5673a3003d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5673a3003d
