import JapanTaxLaw.ApplyFwd4a8968c40cSpec

namespace JapanTaxLaw.ApplyFwd4a8968c40c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4a8968c40c
