import JapanTaxLaw.TransConta696658604Spec

namespace JapanTaxLaw.TransConta696658604

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta696658604
