import JapanTaxLaw.TransCont53c30ab2ddSpec

namespace JapanTaxLaw.TransCont53c30ab2dd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont53c30ab2dd
