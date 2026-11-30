import JapanTaxLaw.ApplyFwd718efd5b26Spec

namespace JapanTaxLaw.ApplyFwd718efd5b26

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd718efd5b26
