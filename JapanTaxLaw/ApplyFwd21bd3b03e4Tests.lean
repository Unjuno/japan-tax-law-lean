import JapanTaxLaw.ApplyFwd21bd3b03e4Spec

namespace JapanTaxLaw.ApplyFwd21bd3b03e4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd21bd3b03e4
