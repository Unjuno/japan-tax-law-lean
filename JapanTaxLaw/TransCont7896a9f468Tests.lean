import JapanTaxLaw.TransCont7896a9f468Spec

namespace JapanTaxLaw.TransCont7896a9f468

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7896a9f468
