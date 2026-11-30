import JapanTaxLaw.TransCont55c449becbSpec

namespace JapanTaxLaw.TransCont55c449becb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont55c449becb
