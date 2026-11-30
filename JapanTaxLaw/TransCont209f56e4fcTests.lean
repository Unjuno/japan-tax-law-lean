import JapanTaxLaw.TransCont209f56e4fcSpec

namespace JapanTaxLaw.TransCont209f56e4fc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont209f56e4fc
