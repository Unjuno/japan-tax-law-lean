import JapanTaxLaw.ApplyFwd6199b442a4Spec

namespace JapanTaxLaw.ApplyFwd6199b442a4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6199b442a4
