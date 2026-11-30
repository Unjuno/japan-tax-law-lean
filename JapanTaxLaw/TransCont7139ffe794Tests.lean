import JapanTaxLaw.TransCont7139ffe794Spec

namespace JapanTaxLaw.TransCont7139ffe794

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7139ffe794
