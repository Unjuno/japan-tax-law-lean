import JapanTaxLaw.TransCont80070a61e8Spec

namespace JapanTaxLaw.TransCont80070a61e8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont80070a61e8
