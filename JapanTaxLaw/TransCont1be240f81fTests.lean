import JapanTaxLaw.TransCont1be240f81fSpec

namespace JapanTaxLaw.TransCont1be240f81f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1be240f81f
