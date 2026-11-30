import JapanTaxLaw.TransCont44b26e1c8fSpec

namespace JapanTaxLaw.TransCont44b26e1c8f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont44b26e1c8f
