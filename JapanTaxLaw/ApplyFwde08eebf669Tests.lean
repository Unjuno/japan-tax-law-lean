import JapanTaxLaw.ApplyFwde08eebf669Spec

namespace JapanTaxLaw.ApplyFwde08eebf669

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde08eebf669
