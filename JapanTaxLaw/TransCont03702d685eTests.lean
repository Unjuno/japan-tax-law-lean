import JapanTaxLaw.TransCont03702d685eSpec

namespace JapanTaxLaw.TransCont03702d685e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont03702d685e
