import JapanTaxLaw.TransConte06ee9e433Spec

namespace JapanTaxLaw.TransConte06ee9e433

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte06ee9e433
