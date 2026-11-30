import JapanTaxLaw.TransCont594ae4e9adSpec

namespace JapanTaxLaw.TransCont594ae4e9ad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont594ae4e9ad
