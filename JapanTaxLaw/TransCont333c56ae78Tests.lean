import JapanTaxLaw.TransCont333c56ae78Spec

namespace JapanTaxLaw.TransCont333c56ae78

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont333c56ae78
