import JapanTaxLaw.TransCont26dcc79ed0Spec

namespace JapanTaxLaw.TransCont26dcc79ed0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont26dcc79ed0
