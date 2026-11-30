import JapanTaxLaw.ApplyFwd5301b26273Spec

namespace JapanTaxLaw.ApplyFwd5301b26273

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5301b26273
