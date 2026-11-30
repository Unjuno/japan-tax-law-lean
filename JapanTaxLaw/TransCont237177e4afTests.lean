import JapanTaxLaw.TransCont237177e4afSpec

namespace JapanTaxLaw.TransCont237177e4af

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont237177e4af
