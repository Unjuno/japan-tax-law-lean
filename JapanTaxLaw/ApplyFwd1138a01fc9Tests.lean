import JapanTaxLaw.ApplyFwd1138a01fc9Spec

namespace JapanTaxLaw.ApplyFwd1138a01fc9

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1138a01fc9
