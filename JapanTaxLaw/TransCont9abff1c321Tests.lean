import JapanTaxLaw.TransCont9abff1c321Spec

namespace JapanTaxLaw.TransCont9abff1c321

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9abff1c321
