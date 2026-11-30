import JapanTaxLaw.TransCont8e0c2bdc14Spec

namespace JapanTaxLaw.TransCont8e0c2bdc14

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8e0c2bdc14
