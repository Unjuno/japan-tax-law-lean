import JapanTaxLaw.TransCont92afa2a33bSpec

namespace JapanTaxLaw.TransCont92afa2a33b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont92afa2a33b
