import JapanTaxLaw.TransConte2d6f6ea30Spec

namespace JapanTaxLaw.TransConte2d6f6ea30

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte2d6f6ea30
