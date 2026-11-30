import JapanTaxLaw.TransConta2da151558Spec

namespace JapanTaxLaw.TransConta2da151558

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta2da151558
