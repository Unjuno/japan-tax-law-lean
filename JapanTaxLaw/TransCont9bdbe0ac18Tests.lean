import JapanTaxLaw.TransCont9bdbe0ac18Spec

namespace JapanTaxLaw.TransCont9bdbe0ac18

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9bdbe0ac18
