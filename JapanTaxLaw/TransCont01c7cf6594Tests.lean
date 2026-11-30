import JapanTaxLaw.TransCont01c7cf6594Spec

namespace JapanTaxLaw.TransCont01c7cf6594

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont01c7cf6594
