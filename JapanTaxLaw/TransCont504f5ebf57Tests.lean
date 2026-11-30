import JapanTaxLaw.TransCont504f5ebf57Spec

namespace JapanTaxLaw.TransCont504f5ebf57

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont504f5ebf57
