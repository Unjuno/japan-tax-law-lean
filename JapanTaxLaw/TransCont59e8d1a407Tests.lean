import JapanTaxLaw.TransCont59e8d1a407Spec

namespace JapanTaxLaw.TransCont59e8d1a407

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont59e8d1a407
