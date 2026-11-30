import JapanTaxLaw.TransCont51677fec94Spec

namespace JapanTaxLaw.TransCont51677fec94

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont51677fec94
