import JapanTaxLaw.TransCont56d94770ddSpec

namespace JapanTaxLaw.TransCont56d94770dd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont56d94770dd
