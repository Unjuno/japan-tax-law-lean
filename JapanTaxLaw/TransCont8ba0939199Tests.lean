import JapanTaxLaw.TransCont8ba0939199Spec

namespace JapanTaxLaw.TransCont8ba0939199

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8ba0939199
