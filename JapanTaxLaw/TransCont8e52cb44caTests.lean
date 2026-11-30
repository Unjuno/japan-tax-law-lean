import JapanTaxLaw.TransCont8e52cb44caSpec

namespace JapanTaxLaw.TransCont8e52cb44ca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8e52cb44ca
