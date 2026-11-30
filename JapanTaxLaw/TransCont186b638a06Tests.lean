import JapanTaxLaw.TransCont186b638a06Spec

namespace JapanTaxLaw.TransCont186b638a06

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont186b638a06
