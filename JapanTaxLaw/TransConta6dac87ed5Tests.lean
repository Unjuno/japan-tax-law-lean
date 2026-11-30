import JapanTaxLaw.TransConta6dac87ed5Spec

namespace JapanTaxLaw.TransConta6dac87ed5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta6dac87ed5
