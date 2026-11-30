import JapanTaxLaw.TransConta9fb28760dSpec

namespace JapanTaxLaw.TransConta9fb28760d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta9fb28760d
