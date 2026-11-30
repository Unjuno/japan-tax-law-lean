import JapanTaxLaw.TransConte222d07e54Spec

namespace JapanTaxLaw.TransConte222d07e54

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte222d07e54
