import JapanTaxLaw.TransConta7fbb78782Spec

namespace JapanTaxLaw.TransConta7fbb78782

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta7fbb78782
