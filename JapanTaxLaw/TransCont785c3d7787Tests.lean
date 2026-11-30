import JapanTaxLaw.TransCont785c3d7787Spec

namespace JapanTaxLaw.TransCont785c3d7787

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont785c3d7787
