import JapanTaxLaw.TransCont7a02cf66efSpec

namespace JapanTaxLaw.TransCont7a02cf66ef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7a02cf66ef
