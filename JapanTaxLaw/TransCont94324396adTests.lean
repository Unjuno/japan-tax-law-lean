import JapanTaxLaw.TransCont94324396adSpec

namespace JapanTaxLaw.TransCont94324396ad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont94324396ad
