import JapanTaxLaw.TransCont92db7afee7Spec

namespace JapanTaxLaw.TransCont92db7afee7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont92db7afee7
