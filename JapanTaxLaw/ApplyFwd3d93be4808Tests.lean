import JapanTaxLaw.ApplyFwd3d93be4808Spec

namespace JapanTaxLaw.ApplyFwd3d93be4808

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3d93be4808
