import JapanTaxLaw.TransCont44c4544f6fSpec

namespace JapanTaxLaw.TransCont44c4544f6f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont44c4544f6f
