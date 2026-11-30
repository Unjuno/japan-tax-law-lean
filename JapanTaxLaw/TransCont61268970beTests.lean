import JapanTaxLaw.TransCont61268970beSpec

namespace JapanTaxLaw.TransCont61268970be

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61268970be
