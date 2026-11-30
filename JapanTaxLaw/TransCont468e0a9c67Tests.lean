import JapanTaxLaw.TransCont468e0a9c67Spec

namespace JapanTaxLaw.TransCont468e0a9c67

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont468e0a9c67
