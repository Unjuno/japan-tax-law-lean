import JapanTaxLaw.TransCont972e83932fSpec

namespace JapanTaxLaw.TransCont972e83932f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont972e83932f
