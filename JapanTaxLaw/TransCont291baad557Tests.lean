import JapanTaxLaw.TransCont291baad557Spec

namespace JapanTaxLaw.TransCont291baad557

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont291baad557
