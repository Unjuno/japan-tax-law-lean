import JapanTaxLaw.TransCont325c014d54Spec

namespace JapanTaxLaw.TransCont325c014d54

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont325c014d54
