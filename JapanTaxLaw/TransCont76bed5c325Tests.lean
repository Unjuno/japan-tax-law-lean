import JapanTaxLaw.TransCont76bed5c325Spec

namespace JapanTaxLaw.TransCont76bed5c325

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont76bed5c325
