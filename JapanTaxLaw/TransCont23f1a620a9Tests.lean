import JapanTaxLaw.TransCont23f1a620a9Spec

namespace JapanTaxLaw.TransCont23f1a620a9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont23f1a620a9
