import JapanTaxLaw.TransCont08a7f2560aSpec

namespace JapanTaxLaw.TransCont08a7f2560a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont08a7f2560a
