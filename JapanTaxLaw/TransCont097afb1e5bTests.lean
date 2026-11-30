import JapanTaxLaw.TransCont097afb1e5bSpec

namespace JapanTaxLaw.TransCont097afb1e5b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont097afb1e5b
