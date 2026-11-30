import JapanTaxLaw.TransCont9a46e4e977Spec

namespace JapanTaxLaw.TransCont9a46e4e977

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9a46e4e977
