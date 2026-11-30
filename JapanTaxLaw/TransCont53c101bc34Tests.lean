import JapanTaxLaw.TransCont53c101bc34Spec

namespace JapanTaxLaw.TransCont53c101bc34

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont53c101bc34
