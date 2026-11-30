import JapanTaxLaw.TransCont7403175dccSpec

namespace JapanTaxLaw.TransCont7403175dcc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7403175dcc
