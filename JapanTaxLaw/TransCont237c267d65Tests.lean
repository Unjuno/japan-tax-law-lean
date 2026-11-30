import JapanTaxLaw.TransCont237c267d65Spec

namespace JapanTaxLaw.TransCont237c267d65

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont237c267d65
