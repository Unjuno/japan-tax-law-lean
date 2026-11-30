import JapanTaxLaw.TransCont69e534bbc1Spec

namespace JapanTaxLaw.TransCont69e534bbc1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont69e534bbc1
