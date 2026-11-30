import JapanTaxLaw.TransCont88155a4869Spec

namespace JapanTaxLaw.TransCont88155a4869

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont88155a4869
