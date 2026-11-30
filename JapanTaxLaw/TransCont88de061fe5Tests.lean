import JapanTaxLaw.TransCont88de061fe5Spec

namespace JapanTaxLaw.TransCont88de061fe5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont88de061fe5
