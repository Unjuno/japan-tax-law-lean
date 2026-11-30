import JapanTaxLaw.TransCont7eafa58386Spec

namespace JapanTaxLaw.TransCont7eafa58386

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7eafa58386
