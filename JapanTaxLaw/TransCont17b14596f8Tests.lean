import JapanTaxLaw.TransCont17b14596f8Spec

namespace JapanTaxLaw.TransCont17b14596f8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont17b14596f8
