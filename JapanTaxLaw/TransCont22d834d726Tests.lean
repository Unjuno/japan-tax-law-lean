import JapanTaxLaw.TransCont22d834d726Spec

namespace JapanTaxLaw.TransCont22d834d726

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont22d834d726
