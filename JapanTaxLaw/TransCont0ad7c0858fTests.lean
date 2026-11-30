import JapanTaxLaw.TransCont0ad7c0858fSpec

namespace JapanTaxLaw.TransCont0ad7c0858f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0ad7c0858f
