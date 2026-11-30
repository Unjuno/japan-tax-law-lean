import JapanTaxLaw.TransCont86579fc815Spec

namespace JapanTaxLaw.TransCont86579fc815

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont86579fc815
