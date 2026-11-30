import JapanTaxLaw.TransCont4f534645adSpec

namespace JapanTaxLaw.TransCont4f534645ad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4f534645ad
