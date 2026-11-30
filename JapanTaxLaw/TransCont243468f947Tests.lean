import JapanTaxLaw.TransCont243468f947Spec

namespace JapanTaxLaw.TransCont243468f947

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont243468f947
