import JapanTaxLaw.TransCont76a176bb70Spec

namespace JapanTaxLaw.TransCont76a176bb70

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont76a176bb70
