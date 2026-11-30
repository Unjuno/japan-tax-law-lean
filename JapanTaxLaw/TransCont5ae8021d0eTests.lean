import JapanTaxLaw.TransCont5ae8021d0eSpec

namespace JapanTaxLaw.TransCont5ae8021d0e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5ae8021d0e
