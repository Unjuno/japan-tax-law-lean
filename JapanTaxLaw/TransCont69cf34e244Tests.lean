import JapanTaxLaw.TransCont69cf34e244Spec

namespace JapanTaxLaw.TransCont69cf34e244

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont69cf34e244
