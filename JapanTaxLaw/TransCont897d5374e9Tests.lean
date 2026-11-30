import JapanTaxLaw.TransCont897d5374e9Spec

namespace JapanTaxLaw.TransCont897d5374e9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont897d5374e9
