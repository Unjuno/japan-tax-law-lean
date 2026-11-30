import JapanTaxLaw.TransCont95abac08aaSpec

namespace JapanTaxLaw.TransCont95abac08aa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont95abac08aa
