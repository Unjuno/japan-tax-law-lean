import JapanTaxLaw.TransCont64fecad783Spec

namespace JapanTaxLaw.TransCont64fecad783

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont64fecad783
