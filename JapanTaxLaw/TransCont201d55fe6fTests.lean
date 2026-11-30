import JapanTaxLaw.TransCont201d55fe6fSpec

namespace JapanTaxLaw.TransCont201d55fe6f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont201d55fe6f
