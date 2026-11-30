import JapanTaxLaw.TransCont23e48cb103Spec

namespace JapanTaxLaw.TransCont23e48cb103

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont23e48cb103
