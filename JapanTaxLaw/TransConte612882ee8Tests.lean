import JapanTaxLaw.TransConte612882ee8Spec

namespace JapanTaxLaw.TransConte612882ee8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte612882ee8
