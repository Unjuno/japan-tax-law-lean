import JapanTaxLaw.TransConta58b1f92e1Spec

namespace JapanTaxLaw.TransConta58b1f92e1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta58b1f92e1
