import JapanTaxLaw.ApplyFwd7004f02e2cSpec

namespace JapanTaxLaw.ApplyFwd7004f02e2c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7004f02e2c
