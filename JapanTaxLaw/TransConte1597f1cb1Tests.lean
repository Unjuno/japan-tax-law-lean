import JapanTaxLaw.TransConte1597f1cb1Spec

namespace JapanTaxLaw.TransConte1597f1cb1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte1597f1cb1
