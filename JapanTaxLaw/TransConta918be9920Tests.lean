import JapanTaxLaw.TransConta918be9920Spec

namespace JapanTaxLaw.TransConta918be9920

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta918be9920
