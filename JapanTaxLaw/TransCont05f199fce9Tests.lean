import JapanTaxLaw.TransCont05f199fce9Spec

namespace JapanTaxLaw.TransCont05f199fce9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont05f199fce9
