import JapanTaxLaw.TaxFinance

/-
# CustomsJointDocumentDemand

Pinned sources:
  Law id: 429CO0000000324 (炭素鋼製突合せ溶接式継手に対して課する不当廉売関税に関する政令)
  Revision: 429CO0000000324_20180331_430CO0000000121 (enforced 2018-03-31)
  Raw path: data/raw/429CO0000000324_20180331_430CO0000000121.law.json
  Raw SHA-256: 6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db
  Article: 第三条（提出書類）(4 paragraphs)
  Exact source_path (modelled):
    p1: LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#1/ParagraphSentence/Sentence#1
    p2: LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#2/ParagraphSentence/Sentence#1
    p3: LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#3/ParagraphSentence/Sentence#1
    p4 (NOT MODELLED): LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#4/ParagraphSentence/Sentence#1
  Normative unit (packet): NORM|e36dac597b86ff8d70827d9b03d398375deacadc68c666b0f057ecf7b3b6fb0d

Verbatim 原文 of the modelled sentences:
  p1: 「税関長は、継手又は保税工場若しくは総合保税地域において行われた継手を原料の一部とする製造による製品である外国貨物を輸入しようとする者に対し、当該継手の原産地を証明した書類を提出させることができる。」
  p2: 「税関長は、大韓民国若しくは中国を原産地とする継手又は保税工場若しくは総合保税地域において行われた大韓民国若しくは中国を原産地とする継手を原料の一部とする製造による製品である外国貨物を輸入しようとする者に対し、当該継手の材料を証する書類その他不当廉売関税の適用の判断のために必要な書類を提出させることができる。」
  p3: 「大韓民国を原産地とする炭素鋼製突合せ溶接式継手又は保税工場若しくは総合保税地域において行われた大韓民国を原産地とする炭素鋼製突合せ溶接式継手を原料の一部とする製造による製品である外国貨物を輸入しようとする者は、当該炭素鋼製突合せ溶接式継手の生産者の作成した当該炭素鋼製突合せ溶接式継手の生産を証する書類その他税率の適用のために必要な書類を税関長に提出しなければならない。」

Variable contract:
  origin : Origin
    Three-way origin class of the 継手 (korea = 大韓民国, china = 中国, other = anything else).
    It is a model-internal classification only; it does NOT define 原産地.
  demands origin : List (Doc × Mode)
    The document requirements of p1-p3 for that origin class.
    Mode.may = 提出させることができる (discretion), Mode.must = 提出しなければならない (duty).
  demandCount origin : Nat
    Number of requirements in `demands origin`.
  cappedCount origin cap : Nat
    min (demandCount origin) cap. `cap` is a caller-supplied observation bound, NOT a statutory number.

Scope: ONLY the document demands of p1-p3 and the may/must distinction. p4 (準用 of
関税法施行令 art.61(2)(3) and 関税暫定措置法施行令 art.28 and its 読み替え) is NOT MODELLED;
the definition of origin (第一条第三項), the substance of the anti-dumping duty, and all
procedures (who files, when, how, consequences) are NOT MODELLED.
LEGAL_REVIEW_PENDING (this is not a legal opinion).

No sorry, admit, axiom or Classical.choice.
-/

namespace JapanTaxLaw.CustomsJointDocumentDemand

/-- 継手の原産地の三分類（このモデル内の分類であり、原産地の定義ではない）。 -/
inductive Origin
  | korea
  | china
  | other
  deriving DecidableEq, Repr

/-- 提出書類の分類。 -/
inductive Doc
  | originCert
  | materialCert
  | decisionDocs
  | productionCert
  | rateDocs
  deriving DecidableEq, Repr

/-- 要求の態様: may = 提出させることができる, must = 提出しなければならない。 -/
inductive Mode
  | may
  | must
  deriving DecidableEq, Repr

/-- 第1項〜第3項の文書要求（origin, doc, mode） -/
def demands (origin : Origin) : List (Doc × Mode) :=
  (Doc.originCert, Mode.may) ::
    match origin with
    | .korea =>
      [(Doc.materialCert, Mode.may), (Doc.decisionDocs, Mode.may),
       (Doc.productionCert, Mode.must), (Doc.rateDocs, Mode.must)]
    | .china => [(Doc.materialCert, Mode.may), (Doc.decisionDocs, Mode.may)]
    | .other => []

def demandCount (origin : Origin) : Nat := (demands origin).length

/-- 上限 cap で切り詰めた件数（境界の観察用） -/
def cappedCount (origin : Origin) (cap : Nat) : Nat := min (demandCount origin) cap

theorem korea_rate_docs_must : (Doc.rateDocs, Mode.must) ∈ demands .korea := by decide

theorem china_has_no_must : (demands .china).all (fun p => p.2 == Mode.may) = true := by decide

theorem other_only_origin_cert : demandCount .other = 1 := by decide

end JapanTaxLaw.CustomsJointDocumentDemand
