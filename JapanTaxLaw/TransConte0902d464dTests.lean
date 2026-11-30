import JapanTaxLaw.TransConte0902d464dSpec

namespace JapanTaxLaw.TransConte0902d464d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte0902d464d
