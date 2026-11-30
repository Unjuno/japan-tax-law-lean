import JapanTaxLaw.TransContb75ec2b56bSpec

namespace JapanTaxLaw.TransContb75ec2b56b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb75ec2b56b
