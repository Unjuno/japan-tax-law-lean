import JapanTaxLaw.TransCont1e2e02fbe7Spec

namespace JapanTaxLaw.TransCont1e2e02fbe7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1e2e02fbe7
