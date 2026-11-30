import JapanTaxLaw.TransCont752ea4250eSpec

namespace JapanTaxLaw.TransCont752ea4250e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont752ea4250e
