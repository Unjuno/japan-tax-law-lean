import JapanTaxLaw.ApplyFwd73d9a4fea9Spec

namespace JapanTaxLaw.ApplyFwd73d9a4fea9

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd73d9a4fea9
