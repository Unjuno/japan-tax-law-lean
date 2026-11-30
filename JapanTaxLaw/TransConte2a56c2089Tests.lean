import JapanTaxLaw.TransConte2a56c2089Spec

namespace JapanTaxLaw.TransConte2a56c2089

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte2a56c2089
