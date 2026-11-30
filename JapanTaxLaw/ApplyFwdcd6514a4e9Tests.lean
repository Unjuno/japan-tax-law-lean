import JapanTaxLaw.ApplyFwdcd6514a4e9Spec

namespace JapanTaxLaw.ApplyFwdcd6514a4e9

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdcd6514a4e9
