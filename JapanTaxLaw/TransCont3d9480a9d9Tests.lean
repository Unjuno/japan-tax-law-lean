import JapanTaxLaw.TransCont3d9480a9d9Spec

namespace JapanTaxLaw.TransCont3d9480a9d9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3d9480a9d9
