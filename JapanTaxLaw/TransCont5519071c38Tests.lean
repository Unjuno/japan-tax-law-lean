import JapanTaxLaw.TransCont5519071c38Spec

namespace JapanTaxLaw.TransCont5519071c38

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5519071c38
