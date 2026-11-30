import JapanTaxLaw.TransCont526a4e8a62Spec

namespace JapanTaxLaw.TransCont526a4e8a62

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont526a4e8a62
