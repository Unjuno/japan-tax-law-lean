import JapanTaxLaw.TransCont86c2861692Spec

namespace JapanTaxLaw.TransCont86c2861692

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont86c2861692
