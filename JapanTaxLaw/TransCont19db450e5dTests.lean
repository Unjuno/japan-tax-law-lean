import JapanTaxLaw.TransCont19db450e5dSpec

namespace JapanTaxLaw.TransCont19db450e5d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont19db450e5d
