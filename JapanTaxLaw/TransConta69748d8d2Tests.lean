import JapanTaxLaw.TransConta69748d8d2Spec

namespace JapanTaxLaw.TransConta69748d8d2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta69748d8d2
