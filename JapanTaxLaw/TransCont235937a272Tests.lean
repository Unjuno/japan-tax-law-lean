import JapanTaxLaw.TransCont235937a272Spec

namespace JapanTaxLaw.TransCont235937a272

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont235937a272
