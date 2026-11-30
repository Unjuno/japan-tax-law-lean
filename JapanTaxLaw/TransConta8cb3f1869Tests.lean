import JapanTaxLaw.TransConta8cb3f1869Spec

namespace JapanTaxLaw.TransConta8cb3f1869

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta8cb3f1869
