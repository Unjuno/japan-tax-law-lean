import JapanTaxLaw.TransConta3814af713Spec

namespace JapanTaxLaw.TransConta3814af713

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta3814af713
