import JapanTaxLaw.TransCont42499ca47fSpec

namespace JapanTaxLaw.TransCont42499ca47f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont42499ca47f
