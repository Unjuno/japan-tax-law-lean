import JapanTaxLaw.TransCont66587c7513Spec

namespace JapanTaxLaw.TransCont66587c7513

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont66587c7513
