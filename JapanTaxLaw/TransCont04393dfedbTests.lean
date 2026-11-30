import JapanTaxLaw.TransCont04393dfedbSpec

namespace JapanTaxLaw.TransCont04393dfedb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont04393dfedb
