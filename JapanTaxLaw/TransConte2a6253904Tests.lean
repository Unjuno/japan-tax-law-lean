import JapanTaxLaw.TransConte2a6253904Spec

namespace JapanTaxLaw.TransConte2a6253904

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte2a6253904
