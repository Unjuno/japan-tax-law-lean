import JapanTaxLaw.ApplyFwd78f276da41Spec

namespace JapanTaxLaw.ApplyFwd78f276da41

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd78f276da41
