import JapanTaxLaw.TransConta0484d77bdSpec

namespace JapanTaxLaw.TransConta0484d77bd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta0484d77bd
