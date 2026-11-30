import JapanTaxLaw.ApplyFwde9468a5aeaSpec

namespace JapanTaxLaw.ApplyFwde9468a5aea

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde9468a5aea
