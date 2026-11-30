import JapanTaxLaw.TransCont34f89067ccSpec

namespace JapanTaxLaw.TransCont34f89067cc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont34f89067cc
