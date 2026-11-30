import JapanTaxLaw.ApplyFwd5543dbeceaSpec

namespace JapanTaxLaw.ApplyFwd5543dbecea

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5543dbecea
