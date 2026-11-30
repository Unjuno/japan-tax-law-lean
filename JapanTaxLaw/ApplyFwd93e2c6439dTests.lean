import JapanTaxLaw.ApplyFwd93e2c6439dSpec

namespace JapanTaxLaw.ApplyFwd93e2c6439d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd93e2c6439d
