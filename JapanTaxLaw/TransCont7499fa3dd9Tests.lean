import JapanTaxLaw.TransCont7499fa3dd9Spec

namespace JapanTaxLaw.TransCont7499fa3dd9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7499fa3dd9
