import JapanTaxLaw.TransCont380c437b87Spec

namespace JapanTaxLaw.TransCont380c437b87

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont380c437b87
