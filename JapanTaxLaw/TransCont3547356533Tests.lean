import JapanTaxLaw.TransCont3547356533Spec

namespace JapanTaxLaw.TransCont3547356533

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3547356533
