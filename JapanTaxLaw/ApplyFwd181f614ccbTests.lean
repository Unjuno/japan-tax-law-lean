import JapanTaxLaw.ApplyFwd181f614ccbSpec

namespace JapanTaxLaw.ApplyFwd181f614ccb

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd181f614ccb
