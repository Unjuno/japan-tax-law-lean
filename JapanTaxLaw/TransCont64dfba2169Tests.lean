import JapanTaxLaw.TransCont64dfba2169Spec

namespace JapanTaxLaw.TransCont64dfba2169

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont64dfba2169
