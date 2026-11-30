import JapanTaxLaw.TransCont81d9312e79Spec

namespace JapanTaxLaw.TransCont81d9312e79

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont81d9312e79
