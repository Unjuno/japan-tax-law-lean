import JapanTaxLaw.TransCont10c945c686Spec

namespace JapanTaxLaw.TransCont10c945c686

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont10c945c686
