import JapanTaxLaw.TransConta63e55708dSpec

namespace JapanTaxLaw.TransConta63e55708d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta63e55708d
