import JapanTaxLaw.TransCont6ae0496678Spec

namespace JapanTaxLaw.TransCont6ae0496678

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6ae0496678
