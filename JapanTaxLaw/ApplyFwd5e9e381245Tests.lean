import JapanTaxLaw.ApplyFwd5e9e381245Spec

namespace JapanTaxLaw.ApplyFwd5e9e381245

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5e9e381245
