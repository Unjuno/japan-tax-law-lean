import JapanTaxLaw.TransCont560ff22e75Spec

namespace JapanTaxLaw.TransCont560ff22e75

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont560ff22e75
