import JapanTaxLaw.TransConta3ae9a4152Spec

namespace JapanTaxLaw.TransConta3ae9a4152

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta3ae9a4152
