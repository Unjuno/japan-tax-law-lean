import JapanTaxLaw.TransCont0665642125Spec

namespace JapanTaxLaw.TransCont0665642125

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0665642125
