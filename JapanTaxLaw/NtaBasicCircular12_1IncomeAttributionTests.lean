import JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution

/-!
# NtaBasicCircular12_1IncomeAttributionTests — カーネル決定テスト
Pin: NTA_INCOME_BASIC_CIRCULAR_12_1 (L4), SHA256 pinned in module header.
-/

namespace JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution

example : attributedOwner (some 7) 3 = 7 := by decide
example : attributedOwner none 3 = 3 := by decide
example : attributedOwner (some 0) 3 = 0 := by decide
example : attributedOwner none 0 = 0 := by decide
example : attributedOwner (some 99) 1 = 99 := by decide
example : attributedOwner none 99 = 99 := by decide

end JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution
