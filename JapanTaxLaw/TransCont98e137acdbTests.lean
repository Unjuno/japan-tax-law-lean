import JapanTaxLaw.TransCont98e137acdbSpec

namespace JapanTaxLaw.TransCont98e137acdb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont98e137acdb
