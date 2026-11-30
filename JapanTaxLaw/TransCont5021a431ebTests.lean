import JapanTaxLaw.TransCont5021a431ebSpec

namespace JapanTaxLaw.TransCont5021a431eb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5021a431eb
