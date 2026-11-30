import JapanTaxLaw.TransCont069e6de264Spec

namespace JapanTaxLaw.TransCont069e6de264

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont069e6de264
