import JapanTaxLaw.TransCont91c79557ebSpec

namespace JapanTaxLaw.TransCont91c79557eb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont91c79557eb
