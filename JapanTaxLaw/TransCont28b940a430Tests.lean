import JapanTaxLaw.TransCont28b940a430Spec

namespace JapanTaxLaw.TransCont28b940a430

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont28b940a430
