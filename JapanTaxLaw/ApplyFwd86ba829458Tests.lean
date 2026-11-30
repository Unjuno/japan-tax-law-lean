import JapanTaxLaw.ApplyFwd86ba829458Spec

namespace JapanTaxLaw.ApplyFwd86ba829458

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd86ba829458
