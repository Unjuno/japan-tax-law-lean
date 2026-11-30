import JapanTaxLaw.TransCont7cef5e26e8Spec

namespace JapanTaxLaw.TransCont7cef5e26e8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7cef5e26e8
