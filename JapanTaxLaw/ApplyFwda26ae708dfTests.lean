import JapanTaxLaw.ApplyFwda26ae708dfSpec

namespace JapanTaxLaw.ApplyFwda26ae708df

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda26ae708df
