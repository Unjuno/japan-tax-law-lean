import JapanTaxLaw.TransCont8877a8dd3eSpec

namespace JapanTaxLaw.TransCont8877a8dd3e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8877a8dd3e
