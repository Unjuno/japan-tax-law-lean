import JapanTaxLaw.TransCont4dd098c48eSpec

namespace JapanTaxLaw.TransCont4dd098c48e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4dd098c48e
