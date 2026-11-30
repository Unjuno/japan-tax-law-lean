import JapanTaxLaw.TransCont32e906b285Spec

namespace JapanTaxLaw.TransCont32e906b285

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont32e906b285
