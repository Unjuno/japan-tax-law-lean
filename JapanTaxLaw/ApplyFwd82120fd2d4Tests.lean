import JapanTaxLaw.ApplyFwd82120fd2d4Spec

namespace JapanTaxLaw.ApplyFwd82120fd2d4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd82120fd2d4
