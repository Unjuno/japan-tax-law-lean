import JapanTaxLaw.NotApplycb49bb8e65Spec

namespace JapanTaxLaw.NotApplycb49bb8e65

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplycb49bb8e65
