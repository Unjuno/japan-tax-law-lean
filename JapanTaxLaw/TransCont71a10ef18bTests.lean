import JapanTaxLaw.TransCont71a10ef18bSpec

namespace JapanTaxLaw.TransCont71a10ef18b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont71a10ef18b
