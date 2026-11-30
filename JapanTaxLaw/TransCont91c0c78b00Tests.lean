import JapanTaxLaw.TransCont91c0c78b00Spec

namespace JapanTaxLaw.TransCont91c0c78b00

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont91c0c78b00
