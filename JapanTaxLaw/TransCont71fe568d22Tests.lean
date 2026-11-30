import JapanTaxLaw.TransCont71fe568d22Spec

namespace JapanTaxLaw.TransCont71fe568d22

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont71fe568d22
