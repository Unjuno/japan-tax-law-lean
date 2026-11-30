import JapanTaxLaw.TransCont9ede66ac8dSpec

namespace JapanTaxLaw.TransCont9ede66ac8d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9ede66ac8d
