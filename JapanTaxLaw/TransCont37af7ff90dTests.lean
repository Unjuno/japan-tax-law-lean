import JapanTaxLaw.TransCont37af7ff90dSpec

namespace JapanTaxLaw.TransCont37af7ff90d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont37af7ff90d
