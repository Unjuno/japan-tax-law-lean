import JapanTaxLaw.TransCont9f758d91a6Spec

namespace JapanTaxLaw.TransCont9f758d91a6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9f758d91a6
