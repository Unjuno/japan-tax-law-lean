import JapanTaxLaw.TransCont571ed36336Spec

namespace JapanTaxLaw.TransCont571ed36336

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont571ed36336
