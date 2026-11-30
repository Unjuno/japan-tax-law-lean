import JapanTaxLaw.TransCont460214f225Spec

namespace JapanTaxLaw.TransCont460214f225

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont460214f225
