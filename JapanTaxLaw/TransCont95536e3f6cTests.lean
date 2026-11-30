import JapanTaxLaw.TransCont95536e3f6cSpec

namespace JapanTaxLaw.TransCont95536e3f6c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont95536e3f6c
