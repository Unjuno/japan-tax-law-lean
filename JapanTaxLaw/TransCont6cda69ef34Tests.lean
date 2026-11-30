import JapanTaxLaw.TransCont6cda69ef34Spec

namespace JapanTaxLaw.TransCont6cda69ef34

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6cda69ef34
