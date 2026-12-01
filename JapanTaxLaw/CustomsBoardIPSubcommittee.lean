import JapanTaxLaw.TaxFinance

/-
# CustomsBoardIPSubcommittee — 関税等不服審査会令 第五条（関税・知的財産分科会の設置）

Pinned source:
  Law id: 412CO0000000277
  Official title: 関税等不服審査会令
  Revision: 412CO0000000277_20160401_428CO0000000168
  Raw snapshot: data/raw/412CO0000000277_20160401_428CO0000000168.law.json
  sha256: c473d24ee2e16ec16f15f5ff52b870890a6ae70648672b3a47c0c26f75cc7709
  Statutory article: 第五条 (Art. 5)
  Normative unit id: NORM|2275122ead484dd730f7ac8f3d999a090a2f30986d9bde70050439c6e998f44c

原文逐語（pinned, verbatim-unique in the whole ordinance）:
  「審査会に、関税・知的財産分科会（以下「分科会」という。）を置く。」

Variable contract:
  `n : Nat` is an index over the subcommittees whose establishment the
  regulation directs. The establishment of 関税・知的財産分科会 is the single
  indexed item (index 0). `isSubcommittee n` decides whether index n is that
  subcommittee; `indicator n` is its 0/1 indicator, useful for counting.

Scope: the establishment norm and its statutory abbreviation only. The
subcommittee's composition, jurisdiction, quorum and procedures are separate
norms and are NOT MODELLED here. No `sorry`, `admit`, `axiom` or classical choice.
-/

namespace JapanTaxLaw.CustomsBoardIPSubcommittee

/-- The statutory full name 関税・知的財産分科会. -/
def fullName : String := "関税・知的財産分科会"

/-- The abbreviation introduced by 以下「分科会」という. -/
def shortName : String := "分科会"

/-- Index of the single subcommittee established by this article. -/
def establishedIndex : Nat := 0

/-- Whether the indexed committee is the one established by art.5. -/
def isSubcommittee (n : Nat) : Bool := decide (n == establishedIndex)

/-- 0/1 indicator of the establishment at index n. -/
def indicator (n : Nat) : Nat := if isSubcommittee n then 1 else 0

/-- The abbreviation denotes exactly the full name defined above. -/
theorem shortName_is_abbreviation : shortName = "分科会" := rfl

end JapanTaxLaw.CustomsBoardIPSubcommittee
