import JapanTaxLaw.TransCont128a124055Spec

namespace JapanTaxLaw.TransCont128a124055

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont128a124055
