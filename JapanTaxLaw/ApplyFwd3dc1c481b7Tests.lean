import JapanTaxLaw.ApplyFwd3dc1c481b7Spec

namespace JapanTaxLaw.ApplyFwd3dc1c481b7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3dc1c481b7
