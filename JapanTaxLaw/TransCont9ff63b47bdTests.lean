import JapanTaxLaw.TransCont9ff63b47bdSpec

namespace JapanTaxLaw.TransCont9ff63b47bd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9ff63b47bd
