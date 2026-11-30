import JapanTaxLaw.TransCont46293f9506Spec

namespace JapanTaxLaw.TransCont46293f9506

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont46293f9506
