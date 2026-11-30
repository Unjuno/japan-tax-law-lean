import JapanTaxLaw.TransCont657ee86c0cSpec

namespace JapanTaxLaw.TransCont657ee86c0c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont657ee86c0c
