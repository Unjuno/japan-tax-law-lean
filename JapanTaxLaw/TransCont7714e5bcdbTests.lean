import JapanTaxLaw.TransCont7714e5bcdbSpec

namespace JapanTaxLaw.TransCont7714e5bcdb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7714e5bcdb
