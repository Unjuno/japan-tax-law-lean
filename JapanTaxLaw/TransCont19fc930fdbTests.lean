import JapanTaxLaw.TransCont19fc930fdbSpec

namespace JapanTaxLaw.TransCont19fc930fdb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont19fc930fdb
