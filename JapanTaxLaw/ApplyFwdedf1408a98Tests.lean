import JapanTaxLaw.ApplyFwdedf1408a98Spec

namespace JapanTaxLaw.ApplyFwdedf1408a98

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdedf1408a98
