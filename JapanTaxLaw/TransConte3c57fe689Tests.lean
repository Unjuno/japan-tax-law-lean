import JapanTaxLaw.TransConte3c57fe689Spec

namespace JapanTaxLaw.TransConte3c57fe689

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte3c57fe689
