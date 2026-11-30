import JapanTaxLaw.TransCont576e619527Spec

namespace JapanTaxLaw.TransCont576e619527

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont576e619527
