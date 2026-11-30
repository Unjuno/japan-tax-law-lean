import JapanTaxLaw.TransCont224d978567Spec

namespace JapanTaxLaw.TransCont224d978567

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont224d978567
