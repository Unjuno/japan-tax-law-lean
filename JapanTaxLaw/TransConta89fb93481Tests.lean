import JapanTaxLaw.TransConta89fb93481Spec

namespace JapanTaxLaw.TransConta89fb93481

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta89fb93481
