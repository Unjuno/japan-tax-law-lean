import JapanTaxLaw.TransCont76b5fa8120Spec

namespace JapanTaxLaw.TransCont76b5fa8120

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont76b5fa8120
