import JapanTaxLaw.TransCont11415ebfcdSpec

namespace JapanTaxLaw.TransCont11415ebfcd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11415ebfcd
