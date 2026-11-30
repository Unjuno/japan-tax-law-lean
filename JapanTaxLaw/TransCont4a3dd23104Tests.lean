import JapanTaxLaw.TransCont4a3dd23104Spec

namespace JapanTaxLaw.TransCont4a3dd23104

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4a3dd23104
