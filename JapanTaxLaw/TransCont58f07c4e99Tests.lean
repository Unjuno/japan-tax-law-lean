import JapanTaxLaw.TransCont58f07c4e99Spec

namespace JapanTaxLaw.TransCont58f07c4e99

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont58f07c4e99
