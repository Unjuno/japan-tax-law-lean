import JapanTaxLaw.ApplyFwd6d3d394d0aSpec

namespace JapanTaxLaw.ApplyFwd6d3d394d0a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6d3d394d0a
