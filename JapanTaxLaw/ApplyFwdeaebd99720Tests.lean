import JapanTaxLaw.ApplyFwdeaebd99720Spec

namespace JapanTaxLaw.ApplyFwdeaebd99720

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdeaebd99720
