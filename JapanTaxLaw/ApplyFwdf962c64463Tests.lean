import JapanTaxLaw.ApplyFwdf962c64463Spec

namespace JapanTaxLaw.ApplyFwdf962c64463

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf962c64463
