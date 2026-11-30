import JapanTaxLaw.TransCont77457a1c04Spec

namespace JapanTaxLaw.TransCont77457a1c04

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont77457a1c04
