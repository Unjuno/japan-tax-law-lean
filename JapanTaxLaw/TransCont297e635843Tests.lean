import JapanTaxLaw.TransCont297e635843Spec

namespace JapanTaxLaw.TransCont297e635843

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont297e635843
