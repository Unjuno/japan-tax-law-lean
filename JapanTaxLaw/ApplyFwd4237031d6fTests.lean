import JapanTaxLaw.ApplyFwd4237031d6fSpec

namespace JapanTaxLaw.ApplyFwd4237031d6f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4237031d6f
