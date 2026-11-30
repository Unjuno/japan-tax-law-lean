import JapanTaxLaw.TransCont88848d4349Spec

namespace JapanTaxLaw.TransCont88848d4349

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont88848d4349
