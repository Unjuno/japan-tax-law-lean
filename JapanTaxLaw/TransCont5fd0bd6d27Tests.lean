import JapanTaxLaw.TransCont5fd0bd6d27Spec

namespace JapanTaxLaw.TransCont5fd0bd6d27

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5fd0bd6d27
