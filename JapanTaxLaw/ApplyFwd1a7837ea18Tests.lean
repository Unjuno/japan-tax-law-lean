import JapanTaxLaw.ApplyFwd1a7837ea18Spec

namespace JapanTaxLaw.ApplyFwd1a7837ea18

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1a7837ea18
