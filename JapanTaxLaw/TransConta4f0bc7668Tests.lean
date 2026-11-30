import JapanTaxLaw.TransConta4f0bc7668Spec

namespace JapanTaxLaw.TransConta4f0bc7668

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta4f0bc7668
