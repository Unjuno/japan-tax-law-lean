import Std
import JapanTaxLaw.TaxFinance

/-
# DefenseCorpPublicCapital100M — 防衛特別法人税に関する省令 第五条 第二項 第一号
（設立時の資本金又は出資金が一億円を超える法人（公益法人等を除く））

Pinned sources:
  Law id: 507M60000040031 (防衛特別法人税に関する省令)
  Revision: 507M60000040031_20260414_508M60000040042 (enforced 2026-04-14)
  Raw snapshot: data/raw/507M60000040031_20260414_508M60000040042.law.json
  Article 5, Paragraph 2, Item 1, Subitem1#1, Subitem1Sentence#1.
  Normative unit: NORM|6a32cc38f4199ea1381c65580926a425fa5e0a8fef86225517e64d4347a89230

Verbatim 原文 needle (scoped main Article 5, 2272 chars):
  「その設立の時における資本金の額又は出資金の額が一億円を超える法人（公益法人等（法人税法第二条第六号に規定する公益法人等をいう。次号及び第三号において同じ。）を除く。）」

Variable contract:
  capital = 設立の時における資本金の額又は出資金の額 (caller-established, Nat 円)
  threshold = 一億 = 100000000
  exceeds100M capital = threshold < capital   （「超える」は strict: 同額は false）

Out of scope: 公益法人等の定義と法人税法第二条第六号参照, sibling items 5(2)(2)/(3),
art. 5's remainder, 防衛特別法人税の算定, other laws and legal effects.
Caveat: capital-threshold patterns exist for other statutes; this is a distinct
law/revision/cell pin, not a novelty claim. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.DefenseCorpPublicCapital100M

/-- 原文の「一億」= 100000000（円）。 -/
def capitalThreshold : Nat := 100000000

/-- 一億円を超えるか（strict inequality）。 -/
def exceeds100M (capital : Nat) : Bool :=
  capitalThreshold < capital

theorem threshold_is_100M : capitalThreshold = 100000000 := rfl

-- 「超える」境界: 同額 false、+1 true
theorem below_threshold : exceeds100M 99999999 = false := by decide
theorem at_threshold : exceeds100M 100000000 = false := by decide
theorem above_threshold : exceeds100M 100000001 = true := by decide
theorem far_above : exceeds100M 500000000 = true := by decide

end JapanTaxLaw.DefenseCorpPublicCapital100M
