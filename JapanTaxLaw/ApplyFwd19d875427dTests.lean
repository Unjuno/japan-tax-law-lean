import JapanTaxLaw.ApplyFwd19d875427dSpec

namespace JapanTaxLaw.ApplyFwd19d875427d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd19d875427d
