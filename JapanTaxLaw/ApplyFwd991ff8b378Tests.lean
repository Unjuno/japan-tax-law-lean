import JapanTaxLaw.ApplyFwd991ff8b378Spec

namespace JapanTaxLaw.ApplyFwd991ff8b378

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd991ff8b378
