import JapanTaxLaw.ApplyFwd8eddd1cc78Spec

namespace JapanTaxLaw.ApplyFwd8eddd1cc78

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8eddd1cc78
