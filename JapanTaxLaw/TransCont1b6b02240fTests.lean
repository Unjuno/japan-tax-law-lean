import JapanTaxLaw.TransCont1b6b02240fSpec

namespace JapanTaxLaw.TransCont1b6b02240f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1b6b02240f
