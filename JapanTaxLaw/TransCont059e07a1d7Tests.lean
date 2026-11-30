import JapanTaxLaw.TransCont059e07a1d7Spec

namespace JapanTaxLaw.TransCont059e07a1d7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont059e07a1d7
