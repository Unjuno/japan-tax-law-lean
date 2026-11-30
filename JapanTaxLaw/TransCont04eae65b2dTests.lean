import JapanTaxLaw.TransCont04eae65b2dSpec

namespace JapanTaxLaw.TransCont04eae65b2d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont04eae65b2d
