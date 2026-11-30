import JapanTaxLaw.TransCont043de893adSpec

namespace JapanTaxLaw.TransCont043de893ad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont043de893ad
