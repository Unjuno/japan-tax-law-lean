import JapanTaxLaw.TransCont95e21e703dSpec

namespace JapanTaxLaw.TransCont95e21e703d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont95e21e703d
