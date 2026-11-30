import JapanTaxLaw.ApplyFwd3634ad9776Spec

namespace JapanTaxLaw.ApplyFwd3634ad9776

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3634ad9776
