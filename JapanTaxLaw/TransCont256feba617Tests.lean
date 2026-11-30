import JapanTaxLaw.TransCont256feba617Spec

namespace JapanTaxLaw.TransCont256feba617

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont256feba617
