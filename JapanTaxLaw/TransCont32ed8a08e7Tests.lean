import JapanTaxLaw.TransCont32ed8a08e7Spec

namespace JapanTaxLaw.TransCont32ed8a08e7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont32ed8a08e7
