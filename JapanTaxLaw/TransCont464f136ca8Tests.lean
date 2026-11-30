import JapanTaxLaw.TransCont464f136ca8Spec

namespace JapanTaxLaw.TransCont464f136ca8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont464f136ca8
