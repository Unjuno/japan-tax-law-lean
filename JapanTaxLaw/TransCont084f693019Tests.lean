import JapanTaxLaw.TransCont084f693019Spec

namespace JapanTaxLaw.TransCont084f693019

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont084f693019
