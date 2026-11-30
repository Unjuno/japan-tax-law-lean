import JapanTaxLaw.ApplyFwd6ec64d1c27Spec

namespace JapanTaxLaw.ApplyFwd6ec64d1c27

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6ec64d1c27
