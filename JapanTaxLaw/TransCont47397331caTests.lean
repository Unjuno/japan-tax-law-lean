import JapanTaxLaw.TransCont47397331caSpec

namespace JapanTaxLaw.TransCont47397331ca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont47397331ca
