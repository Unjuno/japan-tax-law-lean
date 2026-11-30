import JapanTaxLaw.TransCont9208e13507Spec

namespace JapanTaxLaw.TransCont9208e13507

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9208e13507
