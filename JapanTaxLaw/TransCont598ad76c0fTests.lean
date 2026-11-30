import JapanTaxLaw.TransCont598ad76c0fSpec

namespace JapanTaxLaw.TransCont598ad76c0f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont598ad76c0f
