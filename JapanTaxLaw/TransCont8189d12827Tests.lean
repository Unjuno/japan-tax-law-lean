import JapanTaxLaw.TransCont8189d12827Spec

namespace JapanTaxLaw.TransCont8189d12827

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8189d12827
