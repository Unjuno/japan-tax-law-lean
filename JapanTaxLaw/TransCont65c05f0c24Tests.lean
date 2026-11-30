import JapanTaxLaw.TransCont65c05f0c24Spec

namespace JapanTaxLaw.TransCont65c05f0c24

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont65c05f0c24
