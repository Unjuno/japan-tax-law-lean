import JapanTaxLaw.TransCont61842c4663Spec

namespace JapanTaxLaw.TransCont61842c4663

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61842c4663
