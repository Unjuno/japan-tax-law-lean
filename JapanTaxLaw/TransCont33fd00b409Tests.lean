import JapanTaxLaw.TransCont33fd00b409Spec

namespace JapanTaxLaw.TransCont33fd00b409

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont33fd00b409
