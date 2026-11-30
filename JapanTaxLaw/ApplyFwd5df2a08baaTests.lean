import JapanTaxLaw.ApplyFwd5df2a08baaSpec

namespace JapanTaxLaw.ApplyFwd5df2a08baa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5df2a08baa
