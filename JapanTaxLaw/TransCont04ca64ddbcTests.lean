import JapanTaxLaw.TransCont04ca64ddbcSpec

namespace JapanTaxLaw.TransCont04ca64ddbc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont04ca64ddbc
