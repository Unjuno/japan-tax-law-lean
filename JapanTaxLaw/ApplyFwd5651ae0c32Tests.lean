import JapanTaxLaw.ApplyFwd5651ae0c32Spec

namespace JapanTaxLaw.ApplyFwd5651ae0c32

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5651ae0c32
