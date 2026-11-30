import JapanTaxLaw.TransCont12404468e9Spec

namespace JapanTaxLaw.TransCont12404468e9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont12404468e9
