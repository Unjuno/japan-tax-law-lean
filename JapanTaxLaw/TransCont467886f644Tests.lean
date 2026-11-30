import JapanTaxLaw.TransCont467886f644Spec

namespace JapanTaxLaw.TransCont467886f644

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont467886f644
