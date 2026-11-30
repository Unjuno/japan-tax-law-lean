import JapanTaxLaw.TransCont9dfa5f4113Spec

namespace JapanTaxLaw.TransCont9dfa5f4113

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9dfa5f4113
