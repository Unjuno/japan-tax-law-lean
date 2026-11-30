import JapanTaxLaw.TransCont6699dd1216Spec

namespace JapanTaxLaw.TransCont6699dd1216

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6699dd1216
