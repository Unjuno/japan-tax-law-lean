import JapanTaxLaw.NotApply628db61849Spec

namespace JapanTaxLaw.NotApply628db61849

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply628db61849
