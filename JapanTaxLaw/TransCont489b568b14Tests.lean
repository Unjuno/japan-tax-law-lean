import JapanTaxLaw.TransCont489b568b14Spec

namespace JapanTaxLaw.TransCont489b568b14

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont489b568b14
