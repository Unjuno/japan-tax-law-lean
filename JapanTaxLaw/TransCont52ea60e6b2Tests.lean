import JapanTaxLaw.TransCont52ea60e6b2Spec

namespace JapanTaxLaw.TransCont52ea60e6b2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont52ea60e6b2
