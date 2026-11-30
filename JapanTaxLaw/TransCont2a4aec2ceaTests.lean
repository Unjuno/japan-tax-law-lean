import JapanTaxLaw.TransCont2a4aec2ceaSpec

namespace JapanTaxLaw.TransCont2a4aec2cea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2a4aec2cea
