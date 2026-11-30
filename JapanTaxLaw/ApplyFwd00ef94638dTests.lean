import JapanTaxLaw.ApplyFwd00ef94638dSpec

namespace JapanTaxLaw.ApplyFwd00ef94638d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd00ef94638d
