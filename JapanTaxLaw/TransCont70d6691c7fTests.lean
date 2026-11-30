import JapanTaxLaw.TransCont70d6691c7fSpec

namespace JapanTaxLaw.TransCont70d6691c7f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont70d6691c7f
