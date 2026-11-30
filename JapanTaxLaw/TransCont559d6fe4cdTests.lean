import JapanTaxLaw.TransCont559d6fe4cdSpec

namespace JapanTaxLaw.TransCont559d6fe4cd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont559d6fe4cd
