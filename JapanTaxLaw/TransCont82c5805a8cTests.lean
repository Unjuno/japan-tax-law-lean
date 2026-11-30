import JapanTaxLaw.TransCont82c5805a8cSpec

namespace JapanTaxLaw.TransCont82c5805a8c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont82c5805a8c
