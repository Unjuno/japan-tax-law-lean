import JapanTaxLaw.ApplyFwd0e86add810Spec

namespace JapanTaxLaw.ApplyFwd0e86add810

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0e86add810
