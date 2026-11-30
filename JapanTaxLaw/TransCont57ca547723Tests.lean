import JapanTaxLaw.TransCont57ca547723Spec

namespace JapanTaxLaw.TransCont57ca547723

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont57ca547723
