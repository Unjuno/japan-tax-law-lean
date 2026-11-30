import JapanTaxLaw.ApplyFwd69616cb928Spec

namespace JapanTaxLaw.ApplyFwd69616cb928

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd69616cb928
