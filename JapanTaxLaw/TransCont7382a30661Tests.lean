import JapanTaxLaw.TransCont7382a30661Spec

namespace JapanTaxLaw.TransCont7382a30661

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7382a30661
