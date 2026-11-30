import JapanTaxLaw.TransCont4189c6d530Spec

namespace JapanTaxLaw.TransCont4189c6d530

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4189c6d530
