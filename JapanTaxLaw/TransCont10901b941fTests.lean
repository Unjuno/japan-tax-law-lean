import JapanTaxLaw.TransCont10901b941fSpec

namespace JapanTaxLaw.TransCont10901b941f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont10901b941f
