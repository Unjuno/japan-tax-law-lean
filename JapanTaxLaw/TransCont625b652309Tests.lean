import JapanTaxLaw.TransCont625b652309Spec

namespace JapanTaxLaw.TransCont625b652309

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont625b652309
