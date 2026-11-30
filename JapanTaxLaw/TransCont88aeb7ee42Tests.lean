import JapanTaxLaw.TransCont88aeb7ee42Spec

namespace JapanTaxLaw.TransCont88aeb7ee42

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont88aeb7ee42
