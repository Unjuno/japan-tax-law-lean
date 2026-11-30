import JapanTaxLaw.TransCont581f2f6e09Spec

namespace JapanTaxLaw.TransCont581f2f6e09

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont581f2f6e09
