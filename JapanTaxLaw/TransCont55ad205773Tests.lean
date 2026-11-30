import JapanTaxLaw.TransCont55ad205773Spec

namespace JapanTaxLaw.TransCont55ad205773

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont55ad205773
