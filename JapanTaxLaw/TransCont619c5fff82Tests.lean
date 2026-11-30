import JapanTaxLaw.TransCont619c5fff82Spec

namespace JapanTaxLaw.TransCont619c5fff82

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont619c5fff82
