import JapanTaxLaw.TransCont184a736d62Spec

namespace JapanTaxLaw.TransCont184a736d62

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont184a736d62
