import JapanTaxLaw.ApplyFwd1d8ca0df72Spec

namespace JapanTaxLaw.ApplyFwd1d8ca0df72

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1d8ca0df72
