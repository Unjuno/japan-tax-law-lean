import JapanTaxLaw.TransCont577ef3efadSpec

namespace JapanTaxLaw.TransCont577ef3efad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont577ef3efad
