import JapanTaxLaw.ApplyFwd8147722a27Spec

namespace JapanTaxLaw.ApplyFwd8147722a27

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8147722a27
