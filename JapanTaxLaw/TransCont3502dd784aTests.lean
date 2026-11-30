import JapanTaxLaw.TransCont3502dd784aSpec

namespace JapanTaxLaw.TransCont3502dd784a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3502dd784a
