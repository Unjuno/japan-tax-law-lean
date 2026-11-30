import JapanTaxLaw.TransCont5e3220bddcSpec

namespace JapanTaxLaw.TransCont5e3220bddc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5e3220bddc
