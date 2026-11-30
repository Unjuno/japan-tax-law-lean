import JapanTaxLaw.TransCont230c7bc9f7Spec

namespace JapanTaxLaw.TransCont230c7bc9f7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont230c7bc9f7
