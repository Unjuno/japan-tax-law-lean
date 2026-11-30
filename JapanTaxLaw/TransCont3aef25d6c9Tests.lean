import JapanTaxLaw.TransCont3aef25d6c9Spec

namespace JapanTaxLaw.TransCont3aef25d6c9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3aef25d6c9
