import JapanTaxLaw.TransCont981a3e72f9Spec

namespace JapanTaxLaw.TransCont981a3e72f9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont981a3e72f9
