import JapanTaxLaw.TransCont3df8501c38Spec

namespace JapanTaxLaw.TransCont3df8501c38

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3df8501c38
