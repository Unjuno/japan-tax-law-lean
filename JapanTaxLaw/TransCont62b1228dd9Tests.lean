import JapanTaxLaw.TransCont62b1228dd9Spec

namespace JapanTaxLaw.TransCont62b1228dd9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont62b1228dd9
