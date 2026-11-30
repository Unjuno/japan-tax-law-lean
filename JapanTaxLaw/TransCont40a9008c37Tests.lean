import JapanTaxLaw.TransCont40a9008c37Spec

namespace JapanTaxLaw.TransCont40a9008c37

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont40a9008c37
