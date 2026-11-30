import JapanTaxLaw.TransCont4bf4ef7202Spec

namespace JapanTaxLaw.TransCont4bf4ef7202

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4bf4ef7202
