import JapanTaxLaw.ApplyFwd7af2c2070bSpec

namespace JapanTaxLaw.ApplyFwd7af2c2070b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7af2c2070b
