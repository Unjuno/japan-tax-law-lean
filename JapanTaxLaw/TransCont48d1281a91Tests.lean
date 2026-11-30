import JapanTaxLaw.TransCont48d1281a91Spec

namespace JapanTaxLaw.TransCont48d1281a91

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont48d1281a91
