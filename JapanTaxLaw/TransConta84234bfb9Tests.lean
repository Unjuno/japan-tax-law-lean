import JapanTaxLaw.TransConta84234bfb9Spec

namespace JapanTaxLaw.TransConta84234bfb9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta84234bfb9
