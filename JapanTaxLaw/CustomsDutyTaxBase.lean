/-!
# CustomsDutyTaxBase — 関税定率法3条1項の課税標準区分

Pinned source: law `143AC0000000054`, current revision
`143AC0000000054_20260601_508AC0000000005`, effective 2026-06-01.
Source: `data/raw/143AC0000000054_20260601_508AC0000000005.law.json`,
Article 3, Paragraph 1, Sentence 1.
Raw snapshot SHA-256: `924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c`.
Normative unit: `NORM|88116e54e6374f3a288fd1aa1e79fc8167d6e733288dae64920deaaa35ab05ba`.
Structural source path: `LawBody[1]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#1/ParagraphSentence/Sentence#1`.

Verbatim sentence: 「関税は、輸入貨物の価格又は数量を課税標準として課するものとし、その税率は、別表による。」

The sentence specifies two permitted tax-base kinds (imported-goods price or
quantity) and states 「税率は、別表による」. This module
encodes only that interface. It does not classify goods, determine which base
or unit applies to a tariff line, reproduce the tariff schedule, or calculate
customs liability. Those remain separate, unverified source units.
-/

namespace JapanTaxLaw.CustomsDutyTaxBase

/-- The two tax-base kinds expressly named by Customs Tariff Act Article 3(1). -/
inductive TaxBaseKind where
  | importedGoodsPrice
  | importedGoodsQuantity
  deriving DecidableEq, Repr

/-- Values supplied after the tariff line determines the applicable basis.
    Price and quantity stay in separate fields because they have different
    units and Article 3(1) does not define conversion between them. -/
structure TaxBaseInput where
  priceYen : Nat
  quantityUnits : Nat
  deriving DecidableEq, Repr

/-- Article 3(1) selects the base value according to the caller-established
    tariff-line kind. It makes no claim about classification or rate. -/
def baseValue (kind : TaxBaseKind) (input : TaxBaseInput) : Nat :=
  match kind with
  | .importedGoodsPrice => input.priceYen
  | .importedGoodsQuantity => input.quantityUnits

theorem priceBasis_returns_price (input : TaxBaseInput) :
    baseValue .importedGoodsPrice input = input.priceYen := rfl

theorem quantityBasis_returns_quantity (input : TaxBaseInput) :
    baseValue .importedGoodsQuantity input = input.quantityUnits := rfl

end JapanTaxLaw.CustomsDutyTaxBase
