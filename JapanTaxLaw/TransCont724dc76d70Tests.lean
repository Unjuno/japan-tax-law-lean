import JapanTaxLaw.TransCont724dc76d70Spec

namespace JapanTaxLaw.TransCont724dc76d70

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont724dc76d70
