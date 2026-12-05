import JapanTaxLaw.SpecialGiftRate

/-!
# SpecialGiftRate tests — 租税特別措置法 art. 70の2の5 smoke checks

Decidable smoke tests for the special lineal-ascendant gift-tax rate table,
pinned to
  Law id: 325AC0000000073
  Revision: 325AC0000000073_20260401_506AC0000000008
  Amendment enforcement date: 2026-04-01

  Law id: 332AC0000000026
  Revision: 332AC0000000026_20261101_507AC0000000013
  Amendment enforcement date: 2026-11-01

Each `example` covers an art. 70の2の5(1) boundary or requirement:
the two eligibility gates, the special band edges, equivalence with the general
table below ¥2,000,000, and strict domination above it.
-/

namespace JapanTaxLaw

open JapanTaxLaw.TaxFinance

-- 適格ゲート
example : specialGiftEligible ⟨true, true⟩ = true := by decide
example : specialGiftEligible ⟨true, false⟩ = false := by decide
example : specialGiftEligible ⟨false, true⟩ = false := by decide
example : specialGiftEligible ⟨false, false⟩ = false := by decide

-- 非適格なら一般税率だが、70条の2の4の110万円控除は同じく適用
example : specialGiftTax ⟨false, true⟩ 10_000_000 = generalCalendarYearGiftTax 10_000_000 := by decide
example : specialGiftTax ⟨true, false⟩ 10_000_000 = generalCalendarYearGiftTax 10_000_000 := by decide

-- 年間の課税価格100万円・他の贈与なし: 適格性を問わず110万円控除で税額0。
-- 旧分岐は非適格者に21条の5の60万円のみ適用し、4万円を誤計算していた。
example : specialGiftTax ⟨false, true⟩ 1_000_000 = 0 := by decide
example : specialGiftTax ⟨true, false⟩ 1_000_000 = 0 := by decide
example : specialGiftTax ⟨true, true⟩ 1_000_000 = 0 := by decide
example : specialGiftTax ⟨false, true⟩ 1_100_001 = 0 := by decide
example : specialGiftTax ⟨false, true⟩ 1_100_010 = 1 := by decide
example : specialGiftTax ⟨false, true⟩ 1_600_000 = 50_000 := by decide

-- 110万円控除後に一般税率・特例税率が分岐する点も回帰確認
example : generalCalendarYearGiftTax 5_100_000 = 550_000 := by decide
example : specialGiftTax ⟨false, true⟩ 5_100_000 = 550_000 := by decide
example : specialGiftTax ⟨true, true⟩ 5_100_000 = 500_000 := by decide

-- art. 70の2の4: 1,100,000円控除後の課税価格（600,000円ではない）
example : specialGiftTax ⟨true, true⟩ 1_100_000 = 0 := by decide
example : specialGiftTax ⟨true, true⟩ 1_100_001 = specialGiftPortionTax 1 := by decide

-- 一般表との共通帯（¥2,000,000 までは両表とも 10%）
example : specialGiftPortionTax 2_000_000 = giftPortionTax 2_000_000 := by decide
example : specialGiftPortionTax 1_500_000 = giftPortionTax 1_500_000 := by decide

-- 特別表の刻み（一般表より常に有利）
example : specialGiftPortionTax 3_000_000 = 350_000 := by decide
example : specialGiftPortionTax 4_000_000 = 500_000 := by decide
example : specialGiftPortionTax 6_000_000 = 900_000 := by decide
example : specialGiftPortionTax 10_000_000 = 2_100_000 := by decide
example : specialGiftPortionTax 15_000_000 = 4_100_000 := by decide
example : specialGiftPortionTax 30_000_000 = 10_850_000 := by decide
example : specialGiftPortionTax 45_000_000 = 18_350_000 := by decide

-- 55% トップ帯（両表共通）
example : specialGiftPortionTax 45_000_001 =
    TaxRate.applyFloor ⟨55, 100, by decide⟩ 1 + specialGiftPortionTax 45_000_000 := by decide

-- 支配（特別 <= 一般）：有界サンプル
example : specialGiftPortionTax 100_000_000 < giftPortionTax 100_000_000 := by decide

-- ゼロ入力: 贈与額 0 ≤ 基礎控除 1,100,000 → 控除後課税価格 0 → 税額 0
example : specialGiftTax ⟨true, true⟩ 0 = 0 := by decide
-- 小さい正の入力（1..13）: 課税価格 10 円は最初の帯（10%）→ 10 * 10 / 100 = 1 円、
-- 後続の帯は min 差が 0、頂点帯も 10 - 45,000,000 が 0 に saturation して合計 1
example : specialGiftPortionTax 10 = 1 := by decide

end JapanTaxLaw
