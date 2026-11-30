import JapanTaxLaw.TransCont68108cd4caSpec

namespace JapanTaxLaw.TransCont68108cd4ca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont68108cd4ca
