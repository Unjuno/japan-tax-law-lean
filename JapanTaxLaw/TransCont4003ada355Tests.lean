import JapanTaxLaw.TransCont4003ada355Spec

namespace JapanTaxLaw.TransCont4003ada355

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4003ada355
