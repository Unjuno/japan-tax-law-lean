import JapanTaxLaw.TransCont84da95201cSpec

namespace JapanTaxLaw.TransCont84da95201c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont84da95201c
