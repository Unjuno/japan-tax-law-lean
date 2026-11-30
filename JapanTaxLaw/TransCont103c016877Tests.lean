import JapanTaxLaw.TransCont103c016877Spec

namespace JapanTaxLaw.TransCont103c016877

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont103c016877
