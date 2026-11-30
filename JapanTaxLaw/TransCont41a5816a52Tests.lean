import JapanTaxLaw.TransCont41a5816a52Spec

namespace JapanTaxLaw.TransCont41a5816a52

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont41a5816a52
