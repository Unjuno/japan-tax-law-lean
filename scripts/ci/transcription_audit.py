Warning: truncated output (original token count: 189681)
Total output lines: 6336

#!/usr/bin/env python3
"""L1 transcription audit: pinned raw law JSON -> the literal tables in the Lean models.

This audits **transcription fidelity only**: it asserts that the exact rate/amount
literal strings that the Lean L4 models are built on actually occur in the pinned,
byte-hashed e-Gov raw JSON for the current revision pins. It does NOT and cannot
check semantics, scope, exceptions, or legal interpretation. A passing audit means
"the model transcribed the pinned source's literals faithfully" — never
"the model is legally correct".

Design (v1): every check pins (law_id -> current_revision.law_revision_id) from
data/INVENTORY.json (the same ledger cross_law.py checks) and searches the flattened
article/table text for exact substrings (whitespace-normalised). Any miss -> FAIL.
The checker's literals are intentionally written next to the Lean model they back;
if a pin moves, the Lean module is next to change, and this audit is the gate that
forces the two to move together. That is the strongest claim made here.

Exit 0 iff every check passes; otherwise exit 1 and list the misses.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
INVENTORY = REPO / "data" / "INVENTORY.json"


def _norm(s: str) -> str:
    return re.sub(r"[\s　]+", "", s)


def load_law_text(law_id: str) -> str:
    inv = json.loads(INVENTORY.read_text(encoding="utf-8"))
    rec = next((l for l in inv["laws"] if l["law_id"] == law_id), None)
    assert rec is not None, f"law {law_id} not in INVENTORY.json"
    snap = rec.get("raw_snapshot")
    assert snap, f"law {law_id} has no raw snapshot"
    path = REPO / snap["source_file"]
    data = json.loads(path.read_bytes())

    def text(node):
        if isinstance(node, str):
            return node
        if isinstance(node, dict):
            return "".join(text(c) for c in node.get("children", []))
        return ""

    return text(data.get("law_full_text", data))


def find_article_text(law_id: str, article_title: str) -> str | None:
    inv = json.loads(INVENTORY.read_text(encoding="utf-8"))
    rec = next((l for l in inv["laws"] if l["law_id"] == law_id), None)
    snap = rec["raw_snapshot"]["source_file"]
    data = json.loads((REPO / snap).read_bytes())

    def text(node):
        if isinstance(node, str):
            return node
        if isinstance(node, dict):
            return "".join(text(c) for c in node.get("children", []))
        return ""

    def walk(node, in_main=False):
        if isinstance(node, dict):
            tag = node.get("tag")
            if tag == "MainProvision":
                in_main = True
            if tag == "Article" and in_main:
                yield node
                return
            for c in node.get("children", []):
                yield from walk(c, in_main)
        elif isinstance(node, list):
            for c in node:
                yield from walk(c, in_main)

    for a in walk(data.get("law_full_text", data)):
        title = "".join(text(c) for c in a.get("children", []) if c.get("tag") == "ArticleTitle").strip()
        if title == article_title:
            return text(a)
    return None


def contains(haystack: str, needle: str) -> bool:
    return _norm(needle) in _norm(haystack)


# Each check: (name, locator-fn) -> list of literal substrings that must occur.
def checks():
    # HalfTonPassengerCarClass — 災害特別交付税政令 art.7 車両重量0.5トン以下
    yield ("災害特別交付税政令 art.7（乗用自動車 車両重量0.5トン以下）↔ HalfTonPassengerCarClass.lean",
           "346AC0000000089", "article", "第七条", ["車両重量が〇・五トン以下のもの"])

    # UnevenTaxRateClamp — 震災復興特別交付税省令 art.2 不均一課税税率の上下限
    yield ("震災復興特別交付税省令 art.2（不均一課税税率の clamp）↔ UnevenTaxRateClamp.lean",
           "507M60000008043", "article", "第二条", ["当該率が標準税率を超えるときは当該標準税率とし、当該率がそれぞれの税率区分に係る標準税率に０．１を乗じて得た率に満たないときは当該標準税率に０．１を乗じて得た率とする"])

    # CarbonContentCeiling — 不当廉売関税政令 art.1 炭素含有量 0.25 percent ceiling
    yield ("不当廉売関税政令 art.1（炭素含有量0.25パーセント未満）↔ CarbonContentCeiling.lean",
           "504CO0000000372", "article", "第一条", ["炭素の含有量が全重量の〇・二五パーセント未満のもの"])

    # BoronContentInterval — 不当廉売関税政令 art.1 ロ(1) ほう素含有量区間
    yield ("不当廉売関税政令 art.1 ロ(1)（ほう素0.0008%〜0.007%）↔ BoronContentInterval.lean",
           "504CO0000000372", "article", "第一条", ["ほう素の含有量が全重量の〇・〇〇〇八パーセント以上〇・〇〇七パーセント以下のもの"])

    # PreparedRiceCerealMaterial.lean - NORM|ac0926f0... (law 407M50000200018 art.1)
    yield ("law 407M50000200018 art.1 米の調理調整品 ↔ PreparedRiceCerealMaterial.lean",
           "407M50000200018", "article", "第一条", ["特定朝食シリアルの製造に使用する原材料として粒状の米であらかじめ加熱による調理その他の調製をしたもの（米を加熱による調理及び調味をし、乾燥後圧ぺんしたものに限る。以下「米の調理調整品」という。）を輸入しようとする場合"])

    # ElectronicTaxCollectionSystem.lean - NORM|1b925ca2... (law 403M50000040054 art.1)
    yield ("law 403M50000040054 art.1 国税収納命令官等 電子情報処理組織 ↔ ElectronicTaxCollectionSystem.lean",
           "403M50000040054", "article", "第一条", ["国税収納命令官等（税関の国税収納命令官等を除く。以下この号において同じ。）がその所掌に属する国税等の徴収に関する事務を処理するため、財務省に設置される電子計算機と国税収納命令官等の所在する官署に設置される入出力装置とを電気通信回線で接続した電子情報処理組織"])

    # ReducedRetailSalesAllocation.lean - NORM|31d89315... (law 363AC0000000108 art.38)
    yield ("law 363AC0000000108 art.38 元年軽減対象小売等 ↔ ReducedRetailSalesAllocation.lean",
           "363AC0000000108", "file", None, ["元年軽減対象資産の譲渡等を行う事業者が、適用対象期間（その基準期間における課税売上高が五千万円以下である課税期間であって二十八年新消費税法第三十七条第一項の規定の適用を受けない課税期間のうち元年適用日から五年施行日の前日までの期間に該当する期間をいう。）中に国内において行った卸売業及び小売業に係る課税資産の譲渡等の税込価額を税率の異なるごとに区分して合計することにつき困難な事情があるときは、前項の規定の適用を受ける場合を除き、当該税込価額の合計額に小売等軽減仕入割合（第一号に掲げる金額のうちに第二号に掲げる金額の占める割合をいう。第五項及び第六項において同じ。）を乗じて計算した金額（以下この項において「軽減対象小売等税込売上額」という。）に百八分の百を乗じて計算した金額を当該適用対象期間における卸売業及び小売業に係る元年軽減対象資産の譲渡等の対価の額の合計額とし、当該税込価額の合計額から軽減対象小売等税込売上額を控除した残額に百十分の百を乗じて計算した金額を当該適用対象期間における卸売業及び小売業に係る課税資産の譲渡等（元年軽減対象資産の譲渡等に該当するものを除く。）の対価の額の合計額として、この附則及び消費税法の規定を適用することができる。"])

    # ForeignCorpRedemptionTaxCredit.lean - NORM|d0d5fcd2... (law 362CO0000000335 art.3)
    yield ("law 362CO0000000335 art.3 外国法人 株主等償還差益 ↔ ForeignCorpRedemptionTaxCredit.lean",
           "362CO0000000335", "article", "第三条", ["株主等償還差益に対する所得税の額に当該外国法人の当該株主等償還差益に係る割引債に係る所有期間割合を乗じて計算した金額から当該株主等償還差益に係る期間対応差益（当該株主等償還差益に当該外国法人の当該割引債に係る所有期間割合を乗じて計算した金額をいう。）に当該株主等償還差益に係る期間対応差益に対して適用される限度税率を乗じて計算した金額を控除した残額に相当する金額"])

    # GolfCourseTaxGrantSevenTenths.lean - NORM|7128dfb6... (golf-course tax 7/10 grant, law 329M50000002023)
    yield ("地方税法施行規則 art.8の13（ゴルフ場利用税額のあん分・過誤納控除・十分の七）↔ GolfCourseTaxGrantSevenTenths.lean",
           "329M50000002023", "article", "第八条の十三", ["前年度三月から七月までの間に収入した当該市町村に所在するゴルフ場に係るゴルフ場利用税の額（二以上の市町村にまたがつて所在するゴルフ場に係るゴルフ場利用税については当該ゴルフ場利用税の額を当該ゴルフ場の総面積に対する当該市町村に係る当該ゴルフ場の面積の割合によつてあん分した額とし、当該期間内に当該市町村に所在するゴルフ場に係るゴルフ場利用税についての過誤納に係る還付金を歳出予算から支出した場合においては、当該支出した額を控除した額とする。以下本表において「ゴルフ場のゴルフ場利用税の額」という。）の十分の七に相当する額"])

    # PortMunicipalityAllocationBase.lean - NORM|25fa4c2a... (二以上の開港所在市町村, law 332AC0000000077)
    yield ("特別とん譲与税法 art.2(2)（二以上の開港所在市町村・税関収入額を算定基礎）↔ PortMunicipalityAllocationBase.lean",
           "332AC0000000077", "article", "第二条", ["前項の場合において、一の開港に係る開港所在市町村が二以上あるときは、当該二以上の開港所在市町村の区域を管轄区域とする税関（当該開港所在市町村の区域を管轄区域とする税関の支署若しくは出張所又は支署の出張所があるときは、当該税関の支署若しくは出張所又は支署の出張所とする。以下同じ。）に係る特別とん税の収入額に相当する額を当該開港所在市町村に対して譲与するものとする。"])

    # SpecialWardReading.lean - NORM|dd5ec1ac... (特別区への準用 READING, law 422CO0000000221)
    yield ("口蹄疫特例法施行令 art.2(6)（特別区への準用）↔ SpecialWardReading.lean",
           "422CO0000000221", "article", "第二条", ["前各項の規定は、特別区について準用する。"])

    # BenefitTariffLowerRate.lean - NORM|177401da... (便益関税の税率, law 330CO0000000237)
    yield ("関税暫定措置法施行令 art.3（便益関税の税率・低い税率の優先）↔ BenefitTariffLowerRate.lean",
           "330CO0000000237", "article", "第三条",
           ["前条に規定する同譲許表に掲げる貨物に対して課する関税の税率は、当該貨物の区分に応じ、同譲許表に定める税率とする。",
            "前項の規定は、同項に定める税率より低い税率を定める法令の規定の適用を妨げない。"])

    # PetroleumGasRefundAmount — 石油ガス税法施行規則 art.12(3)(1)
    yield ("石油ガス税法施行規則 art.12(3)一（領収不能金額＝重量×税率−他法控除額）↔ PetroleumGasRefundAmount.lean",
           "341CO0000000005", "article", "第十二条", ["販売代金の領収をすることができなくなつた課税石油ガスの重量（石油ガス税を免除されるものの重量を除く。次号において同じ。）につき"])

    yield ("石油ガス税法施行令 art.12(3)二（未収販売代金割合×重量×税率）↔ PetroleumGasPartialRefund.lean",
           "341CO0000000005", "article", "第十二条", ["販売代金のうちに占める当該領収をすることができなくなつた販売代金の割合を販売代金の領収をすることができなくなつた課税石油ガスの重量に乗じて得た重量につき、当該課税石油ガスを石油ガスの充てん場から移出した日において適用された石油ガス税の税率により計算した金額"])

    # EarthquakeSpecialGrantFY8NetAmount — 令和8年度震災復興特別交付税省令 art.2
    yield ("令和8年度震災復興特別交付税省令 art.2（過年度算入額控除・負数は零）↔ EarthquakeSpecialGrantFY8NetAmount.lean",
           "508M60000008066", "article", "第二条", ["東日本大震災について、総務大臣が調査した次の表の上欄に掲げる項目ごとの数値に、それぞれ下欄に掲げる額を乗じて得た額の合算額から平成二十三年度分の特別交付税及び震災復興特別交付税並びに平成二十四年度分、平成二十五年度分、平成二十六年度分、平成二十七年度分、平成二十八年度分、平成二十九年度分、平成三十年度分、令和元年度分、令和二年度分、令和三年度分、令和四年度分、令和五年度分、令和六年度分及び令和七年度分の震災復興特別交付税の額の算定の基礎に算入された額を控除した額（当該額が負数となるときは、零とする。）"])

    # DoubtfulReceivableDeduction (restored registered check)
    yield ("DoubtfulReceivableDeduction ↔ DoubtfulReceivableDeduction.lean", "326M50000040055", "article", "第二十二条の三", ["取立不能のおそれのある債権については、事業年度の末日においてその時に取り立てることができないと見込まれる額を控除しなければならない。"])

    # FifthWheelGrossWeight (restored registered check)
    yield ("FifthWheelGrossWeight ↔ FifthWheelGrossWeight.lean", "346CO0000000275", "article", "第五条", ["その自動車検査証に記録される車両総重量から第五輪荷重を控除し牽けん引重量を加えた重量"])
    # Exact queue subunit for the deduction term in the same arithmetic clause.
    yield ("FifthWheelGrossWeight exact deduction unit ↔ FifthWheelGrossWeight.lean", "346CO0000000275", "article", "第五条", ["引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し"])

    # ShipProvisionalRateReduction (restored registered check)
    yield ("ShipProvisionalRateReduction ↔ ShipProvisionalRateReduction.lean", "342AC0000000035", "article", "第十七条", ["同号（二）の税率欄に掲げる割合から千分の四を控除した割合とする"])

    # CustomsTerritoryCountryInclusion.lean - NORM|e0b9627e... (関税制度地域の国包含 CONDITION, law 414CO0000000116)
    yield ("経済連携協定緊急措置政令 art.2(1)(1)（関税制度地域の国包含）↔ CustomsTerritoryCountryInclusion.lean",
           "414CO0000000116", "article", "第二条", ["当該調査の対象となる国（固有の関税及び貿易に関する制度を有する地域を含む。以下同じ。）"])

    # SubstituteMemberResidualTerm.lean - NORM|cf722af4... (補欠委員の残任期間 EXCEPTION, law 412CO0000000278)
    yield ("国税審議会令 art.4(1) ただし書（補欠委員の残任期間）↔ SubstituteMemberResidualTerm.lean",
           "412CO0000000278", "article", "第四条", ["ただし、補欠の委員の任期は、前任者の残任期間とする。"])

    # OkinawaDividedCertificateIssuance.lean - NORM|3c61e721... (沖縄分割証明書交付 CONDITION, law 347M50010000033)
    yield ("沖縄減免税割当省令 art.4(2)（分割証明書交付）↔ OkinawaDividedCertificateIssuance.lean",
           "347M50010000033", "article", "第四条", ["沖縄県知事は、前項の申請書を受理したときは、申請に係る証明書に代えて、分割した証明書を交付するものとする。"])

    # ImmediateRetaliationException.lean - NORM|191808d9... (直ちに措置をとる場合の例外 EXCEPTION, law 406CO0000000418)
    yield ("報復関税等政令 art.2(1) ただし書（直ちに措置をとる場合の例外）↔ ImmediateRetaliationException.lean",
           "406CO0000000418", "article", "第二条", ["ただし、報復関税等に係る措置を直ちにとる必要があると認められる場合は、この限りでない。"])

    # EvidenceNonSubmissionException.lean - NORM|f7b116e1... (証拠不提出の例外 EXCEPTION, law 406CO0000000415)
    yield ("相殺関税政令 art.7(4) ただし書（証拠不提出の例外）↔ EvidenceNonSubmissionException.lean",
           "406CO0000000415", "article", "第七条", ["ただし、当該利害関係者が相当な期間内に当該証拠又は証言を提供しない場合は、この限りでない。"])

    # DividedCertificateIssuance.lean - NORM|834e3b37... (分割証明書交付 CONDITION, law 340M50010000013)
    yield ("とうもろこし等関税割当省令 art.4(2)（分割証明書交付）↔ DividedCertificateIssuance.lean",
           "340M50010000013", "article", "第四条", ["農林水産大臣は、前項の申請書を受理したときは、申請に係る証明書に代えて、分割した証明書を交付するものとする。"])

    # MinisterialNecessityException.lean - NORM|045b8c69... (特に必要場合の例外 EXCEPTION, law 336CO0000000153)
    yield ("関税割当制度政令 art.2(4) ただし書（特に必要な場合の例外）↔ MinisterialNecessityException.lean",
           "336CO0000000153", "article", "第二条", ["ただし、農林水産大臣又は経済産業大臣が特に必要があると認めるときは、この限りでない。"])

    # TouristTaxTaxablePassengers — 国際観光旅客税法施行規則 art.3(2) ホ (restored)
    yield ("国際観光旅客税法施行規則 art.3(2) ホ（課税旅客数＝イ−(ロ+ハ+ニ)）↔ TouristTaxTaxablePassengers.lean",
           "430M60000040039", "article", "第三条", ["イに掲げる数からロからニまでに掲げる数の合計数を控除した数"])

    # TaxResearchCouncilQuorum — 税制調査会組織規則 art.7 §1 定足数
    yield ("税制調査会組織規則 art.7（委員の三分の一以上の出席）↔ TaxResearchCouncilQuorum.lean",
           "425CO0000000025", "article", "第七条", ["調査会は、委員の三分の一以上が出席しなければ、会議を開き、議決することができない。"])

    yield ("航空機燃料税法 art. 14(1) 第四号（納付すべき税額＝二号税額−前号税額）↔ AircraftFuelTaxPayable.lean", "347AC0000000007", "article", "第十四条", ["第二号に掲げる航空機燃料税額から前号に掲げる航空機燃料税額を控除した金額"])

    yield ("自動車重量譲与税法 art. 4（譲与額の千円未満端数を控除）↔ AutoWeightGrantRounding.lean", "346AC0000000090", "article", "第四条", ["千円未満の端数金額があるときは、その端数金額を控除した金額"])

    # PrevParagraphTwoThreeReading.lean - NORM|f5c77990... (前条二・三項準用 READING, law 327CO0000000124)
    yield ("米軍地位協定臨時特例法施行令 art.3_2(2)（前条二・三項準用）↔ PrevParagraphTwoThreeReading.lean",
           "327CO0000000124", "article", "第三条の二", ["前条第二項及び第三項の規定は、前項の課税石油ガスについて準用する。"])

    # TokyoAsCityDeeming.lean - NORM|1a2cafd55f792102d5682dcc811260486c83126edbf8985d8a31d64c3eddb32f
    # 特別とん譲与税法 第六条第一項 第二文 (DEEMING 「都を市とみなして」).
    # Needle is in MainProvision Article 第六条; revision pinned in INVENTORY.
    yield ("特別とん譲与税法 art.6(1)（都を市とみなす）↔ TokyoAsCityDeeming.lean",
           "332AC0000000077", "article", "第六条",
           ["この場合においては、都を市とみなして、この法律の規定を適用する。"])

    # PrivateContractPublicAuctionReading.lean - NORM|d692d7da... (随意契約公売準用 READING, law 337M50000040031)
    yield ("国税徴収法施行規則 art.1_6（随意契約時の公売規定準用）↔ PrivateContractPublicAuctionReading.lean",
           "337M50000040031", "article", "第一条の六", ["（随意契約により不動産を売却する場合における公売の規定の準用）"])

    # ApprovalRevocationSameTreatment.lean - NORM|09558050... (承認取消し時も同様 CONDITION, law 341M50000040004)
    yield ("石油ガス税法施行規則 art.1(5)（承認取消し時も同様）↔ ApprovalRevocationSameTreatment.lean",
           "341M50000040004", "article", "第一条", ["その承認を取り消す場合も、また同様とする。"])

    yield ("BusinessTaxCollectionCostRate5.lean — 地方税法施行規則 art.24の28 徴収費5%",
           "329M50000002023", "file", None,
           ["事業所税の額の百分の五に相当する額とする"])

    yield ("LightMotorVehicleTaxShortfallSurcharge35.lean — 地方税法 art.30の2 不足額加算35%",
           "325AC0000000226", "file", None,
           ["同項の不足額に、これに百分の三十五の割合を乗じて計算した金額を加算した金額とする"])

    yield ("MotorVehicleTaxShortfallSurcharge35.lean — 地方税法 art.12の5 不足額加算35%",
           "325AC0000000226", "file", None,
           ["同項の不足額に、これに百分の三十五の割合を乗じて計算した金額を加算した金額とする"])

    yield ("SpecialMeasuresOrderRate75.lean — 租税特別措置法施行令 art.5の5 75%",
           "332CO0000000043", "file", None,
           ["法第十条の三第一項に規定する政令で定める割合は、百分の七十五とする"])

    # 法人税法 art. 66 — CorporateTaxRate.lean
    yield ("法人税法 art. 66（法人税率）↔ CorporateTaxRate.lean (smeRate 19% / ordinaryRate 23.2% / 年800万円 cap / 資本金1億円以下)",
           "340AC0000000034",
           "article", "第六十六条",
           ["百分の二十三・二の税率", "百分の十九の税率", "年八百万円以下", "資本金の額若しくは出資金の額が一億円以下"])

    # 相続税法 art. 21-7 — GiftTax.lean
    yield ("相続税法 art. 21-7（贈与税の税率）↔ GiftTax.lean (giftRateTable 10/15/20/30/40/45/50%, 上限55%)",
           "325AC0000000073",
           "article", "第二十一条の七",
           ["二百万円以下の金額百分の十", "三百万円を超え四百万円以下の金額百分の二十",
            "六百万円を超え千万円以下の金額百分の四十", "千五百万円を超え三千万円以下の金額百分の五十",
            "三千万円を超える金額百分の五十五"])

    # 相続税法 art. 21-5 — GiftTax.lean (giftBasicDeduction)
    yield ("相続税法 art. 21-5（贈与税の基礎控除・六十万円）↔ GiftTax.lean (giftBasicDeduction 600_000)",
           "325AC0000000073",
           "article", "第二十一条の五",
           ["課税価格から六十万円を控除する"])

    # 所得税法 art. 89 — IndividualIncomeTax.lean
    yield ("所得税法 art. 89(1)（税率）↔ IndividualIncomeTax.lean (taxBands 5/10/20/23/33/40%, topTaxRate 45%)",
           "340AC0000000033",
           "article", "第八十九条",
           ["百九十五万円以下の金額百分の五", "三百三十万円を超え六百九十五万円以下の金額百分の二十",
            "九百万円を超え千八百万円以下の金額百分の三十三", "四千万円を超える金額百分の四十五"])

    # 印紙税法 別表第一 第一号 — StampTable.lean (contractStampDuty)
    yield ("印紙税法 別表第一 第一号（契約書）↔ StampTable.lean (contractStampDuty)",
           "342AC0000000023",
           "file", None,
           ["十万円以下のもの二百円十万円を超え五十万円以下のもの四百円",
            "五十万円を超え百万円以下のもの千円百万円を超え五百万円以下のもの二千円",
            "五百万円を超え千万円以下のもの一万円千万円を超え五千万円以下のもの二万円",
            "五十億円を超えるもの六十万円"])

    # 印紙税法 別表第一 第二号 — StampTable.lean (workContractStampDuty)
    yield ("印紙税法 別表第一 第二号（請負に関する契約書）↔ StampTable.lean (workContractStampDuty)",
           "342AC0000000023",
           "file", None,
           ["百万円以下のもの二百円百万円を超え二百万円以下のもの四百円",
            "二百万円を超え三百万円以下のもの千円三百万円を超え五百万円以下のもの二千円"])

    # 租税特別措置法 art. 31の4 — DeemedCapitalGainsCost.lean (pct 5%)
    yield ("租税特別措置法 art. 31の4（長期譲渡所得の概算取得費）↔ DeemedCapitalGainsCost.lean (transferPrice * 5 / 100)",
           "332AC0000000026",
           "article", "第三十一条の四",
           ["百分の五に相当する金額とする"])

    # 租税特別措置法 art. 67の2 — PhaseECorpRates.lean (specialMedicalCorpTax, 19%)
    yield ("租税特別措置法 art. 67の2(1)（特定の医療法人の法人税率の特例・百分の十九）↔ PhaseECorpRates.lean (specialMedicalCorpTax)",
           "332AC0000000026",
           "article", "第六十七条の二",
           ["百分の十九の税率により"])

    # 租税特別措置法 art. 68 — PhaseECorpRates.lean (coopSpecialCap 10億, excess 22%)
    yield ("租税特別措置法 art. 68(1)(2)（特定の協同組合等の法人税率の特例）↔ PhaseECorpRates.lean (coopSpecialCap 1_000_000_000, coopSpecialExcessRate 22%)",
           "332AC0000000026",
           "article", "第六十八条",
           ["十億円（事業年度が一年に満たない協同組合等については、十億円に当該事業年度の月数を乗じてこれを十二で除して計算した金額とする。）を超える部分の金額については、百分の二十二"])

    # 相続税法 art. 19-2 — SpouseRelief.lean (spouseReliefYiBasis, spouseReliefRelevantBasis, spouseRelief, taxAfterSpouseRelief)
    yield ("相続税法 art. 19-2（配偶者に対する相続税額の軽減・イの法定相続分／一億六千万円の下限額・ロの課税価格）↔ SpouseRelief.lean (spouseReliefYiBasis, spouseReliefRelevantBasis, spouseRelief, taxAfterSpouseRelief)",
           "325AC0000000073",
           "article", "第十九条の二",
           ["イ当該相続又は遺贈により財産を取得した全ての者に係る相続税の課税価格の合計額に民法第九百条（法定相続分）の規定による当該配偶者の相続分",
            "一億六千万円",
            "ロ当該相続又は遺贈により財産を取得した配偶者に係る相続税の課税価格に相当する金額"])

    # 租税特別措置法 art. 87の2 — LowAlcoholDutySpecialRate.lean (lowAlcoholDutyPerKiloLitre)
    yield ("租税特別措置法 art. 87の2（低アルコール分の蒸留酒類等に係る酒税の税率の特例: 十一度未満 10万円／十一度以上十三度未満 10万円＋10度超一度ごとに1万円）↔ LowAlcoholDutySpecialRate.lean",
           "332AC0000000026",
           "article", "第八十七条の二",
           ["酒類の製造場から移出され、又は保税地域から引き取られる酒税法第三条第五号に規定する蒸留酒類",
            "（リキュールについては、アルコール分が十二度未満のものに限る。）",
            "一アルコール分が十一度未満のもの十万円",
            "二アルコール分が十一度以上十三度未満のもの十万円にアルコール分が十度を超える一度ごとに一万円を加えた金額"])

    # 租税特別措置法 art. 9の3の二 — ListedDividendWithholding.lean (listedDividendRate, withholdingBase, withholdingNet)
    yield ("租税特別措置法 art. 9の3の二（上場株式等の配当等に係る源泉徴収義務等の特例: 百分の十五（大口株主等については百分の二十）／控除対象額は所得税の額を限度とする）↔ ListedDividendWithholding.lean (listedDividendRate, withholdingGross, withholdingDeduction, withholdingNet)",
           "332AC0000000026",
           "article", "第九条の三の二",
           ["その交付をする金額（第三項の規定により控除する同項各号に定める金額がある場合には、当該金額その他の政令で定める金額を加算した金額）",
            "に百分の十五（第一号に掲げる配当等でその配当等の支払をする内国法人に係る大口株主等に対し交付をするものについては、百分の二十）の税率を乗じて計算した金額の所得税を徴収し",
            "当該各号に定める金額は、同項の規定により徴収して納付すべき当該上場株式等の配当等に係る所得税の額を限度として当該所得税の額から控除する"])

    # 租税特別措置法 art. 31の3 — ResidentialTransferSpecialTax.lean (residentialGainTax)
    yield ("租税特別措置法 art. 31の3（居住用財産を譲渡した場合の長期譲渡所得の課税の特例: ¥60,000,000 以下で百分の十／超で ¥6,000,000 + 百分の十五）↔ ResidentialTransferSpecialTax.lean (residentialGainTax, residentialBoundary)",
           "332AC0000000026",
           "article", "第三十一条の三",
           ["課税長期譲渡所得金額が六千万円以下である場合当該課税長期譲渡所得金額の百分の十に相当する金額",
            "課税長期譲渡所得金額から六千万円を控除した金額の百分の十五に相当する金額",
            "所有期間が十年を超えるもののうち居住用財産に該当するものの譲渡"])

    # 租税特別措置法 art. 31の2 — ExcellentLandTransferSpecialTax.lean (excellentLandGainTax)
    yield ("租税特別措置法 art. 31の2（優良住宅地の造成等のために土地等を譲渡した場合の長期譲渡所得の課税の特例: ¥20,000,000 以下で百分の十／超で ¥2,000,000 + 百分の十五）↔ ExcellentLandTransferSpecialTax.lean (excellentLandGainTax, excellentLandBoundary)",
           "332AC0000000026",
           "article", "第三十一条の二",
           ["課税長期譲渡所得金額が二千万円以下である場合当該課税長期譲渡所得金額の百分の十に相当する金額",
            "課税長期譲渡所得金額から二千万円を控除した金額の百分の十五に相当する金額",
            "優良住宅地等のための譲渡に該当するとき"])

    # 租税特別措置法 art. 70の2の5 — SpecialGiftRate.lean (specialGiftRateTable)
    yield ("租税特別措置法 art. 70の2の5(1)（直系尊属から贈与を受けた場合の贈与税の税率の特例）↔ SpecialGiftRate.lean (specialGiftRateTable)",
           "332AC0000000026",
           "article", "第七十条の二の五",
           ["二百万円以下の金額百分の十", "四千五百万円を超える金額百分の五十五"])

    # 租税特別措置法 art. 91 — StampDutySpecial91.lean (special91Item1 / special91Item2)
    yield ("租税特別措置法 art. 91(1)(2)（不動産譲渡契約書等に係る印紙税の税率の特例）↔ StampDutySpecial91.lean (special91Item1/2)",
           "332AC0000000026",
           "article", "第九十一条",
           ["十万円を超え五十万円以下のもの二百円", "五十万円を超え百万円以下のもの五百円",
            "百万円を超え二百万円以下のもの二百円", "五十億円を超えるもの四十八万円"])

    # 法人税法 art. 67 — CorporateSurtax.lean (特定同族会社の留保金額に対する加算税率 10/15/20%)
    yield ("法人税法 art. 67(1)(5)(6)（特定同族会社の留保金額に加算される特別税率 10/15/20%・留保控除額・月数按分）↔ CorporateSurtax.lean (specialSurtax, retentionMinDeduction, incomeFortyPct, prorated)",
           "340AC0000000034",
           "article", "第六十七条",
           ["年三千万円以下の金額百分の十", "年三千万円を超え、年一億円以下の金額百分の十五", "一億円を超える金額百分の二十",
            "二年二千万円", "の百分の四十に相当する金額",
            "三千万円を十二で除し、これに当該事業年度の月数を乗じて計算した金額",
            "一億円を十二で除し、これに当該事業年度の月数を乗じて計算した金額",
            "「二千万円を十二で除し、これに当該事業年度の月数を乗じて計算した金額」とする"])

    # 相続税法 art. 18 — InheritanceSurcharge.lean (相続税額の加算 百分の二十)
    yield ("相続税法 art. 18(1)（相続税額の加算・百分の二十）↔ InheritanceSurcharge.lean (surcharge20, inheritanceSurcharge)",
           "325AC0000000073",
           "article", "第十八条",
           ["その百分の二十に相当する金額を加算した金額とする"])

    # 国税通則法 art. 118 — TaxRounding.lean (thousandYenFloor)
    yield ("国税通則法 art. 118(1)（課税標準の端数計算等・千円未満切り捨て）↔ TaxRounding.lean (thousandYenFloor)",
           "337AC0000000066",
           "article", "第百十八条",
           ["その額に千円未満の端数があるとき、又はその全額が千円未満であるときは、その端数金額又はその全額を切り捨てる"])

    # 国税通則法 art. 119 — TaxRounding.lean (hundredYenFloor)
    yield ("国税通則法 art. 119(1)（確定金額の端数計算等・百円未満切り捨て）↔ TaxRounding.lean (hundredYenFloor)",
           "337AC0000000066",
           "article", "第百十九条",
           ["確定金額に百円未満の端数があるとき、又はその全額が百円未満であるときは、その端数金額又はその全額を切り捨てる"])

    # 相続税法 art. 15 — InheritanceTax.lean (inheritanceBasicDeduction 3,000万 + 600万 × heirs)
    yield ("相続税法 art. 15(1)（遺産に係る基礎控除：三千万円と六百万円に相続人の数を乗じた金額との合計額）↔ InheritanceTax.lean (inheritanceBasicDeduction)",
           "325AC0000000073",
           "article", "第十五条",
           ["三千万円と六百万円に当該被相続人の相続人の数を乗じて算出した金額との合計額"])

    # 相続税法 art. 16 — InheritanceTax.lean (inheritanceRateTable)
    yield ("相続税法 art. 16（相続税の総額における速算表・10%/15%/20%/30%/40%/45%/50%, 上限55%）↔ InheritanceTax.lean (inheritanceRateTable, inheritanceTopRate)",
           "325AC0000000073",
           "article", "第十六条",
           ["千万円以下の金額百分の十", "千万円を超え三千万円以下の金額百分の十五",
            "五千万円を超え一億円以下の金額百分の三十", "六億円を超える金額百分の五十五"])

    # 相続税法 art. 19 — GiftAddBack.lean (giftAddBack: 7年以内贈与加算, 100万円控除)
    yield ("相続税法 art. 19(1)（相続開始前七年以内の贈与加算・三年超の部分は百万円控除）↔ GiftAddBack.lean (giftAddBack)",
           "325AC0000000073",
           "article", "第十九条",
           ["相続の開始前七年以内に当該相続に係る被相続人から贈与により財産を取得したことがある場合",
            "当該財産の価額の合計額から百万円を控除した残額",
            "相続の開始前三年以内に取得した財産以外の財産にあつては"])

    # 相続税法 art. 20 — InheritanceSuccessiveDeduction.lean (successiveRate1/2/3)
    yield ("相続税法 art. 20（相次相続控除）↔ InheritanceSuccessiveDeduction.lean (successiveRate1/2/3)",
           "325AC0000000073",
           "article", "第二十条",
           ["開始前十年以内に開始した相続", "百分の百を超える場合には、百分の百の割合",
            "これを一年とする"])

    # 相続税法 art. 21-6 — SpousalGiftDeduction.lean (spousalDeduction 二千万円 cap)
    yield ("相続税法 art. 21-6(1)（贈与税の配偶者控除・二千万円上限）↔ SpousalGiftDeduction.lean (spousalDeduction)",
           "325AC0000000073",
           "article", "第二十一条の六",
           ["課税価格から二千万円", "婚姻期間が二十年以上"])

    # 印紙税法 art. 20 — StampDuty.lean (stampAuditPenalty 3x, stampDeclaredPenalty +10%, floor ¥1,000)
    yield ("印紙税法 art. 20（印紙納付に係る過怠税）↔ StampDuty.lean (stampAuditPenalty/stampDeclaredPenalty/stampDutyFloor)",
           "342AC0000000023",
           "article", "第二十条",
           ["その二倍に相当する金額との合計額", "百分の十の割合を乗じて計算した金額",
            "過怠税の合計額が千円に満たないときは、これを千円とする",
            "第二項の規定の適用を受けた過怠税のみに係る合計額であるときは、当該過怠税の合計額については、前項の規定の適用はない",
            "当該消されていない印紙の額面金額に相当する金額の過怠税"])

    # 登録免許税法 別表第一（一） — RegistrationTax.lean (realEstateMilleRate)
    yield ("登録免許税法 別表第一（一）（不動産の登記）↔ RegistrationTax.lean (realEstateMilleRate)",
           "342AC0000000035",
           "file", None,
           ["所有権の保存の登記不動産の価額千分の四",
            "共有物の分割による移転の登記不動産の価額千分の四",
            "相続又は法人の合併による移転の登記不動産の価額千分の四",
            "その他の原因による移転の登記不動産の価額千分の二十",
            "設定又は転貸の登記不動産の価額千分の十",
            "相続又は法人の合併による移転の登記不動産の価額千分の二",
            "共有に係る権利の分割による移転の登記不動産の価額千分の二",
            "その他の原因による移転の登記不動産の価額千分の十",
            "配偶者居住権の設定の登記不動産の価額千分の二",
            "債権金額、極度金額又は不動産工事費用の予算金額千分の四",
            "相続又は法人の合併による移転の登記債権金額又は極度金額千分の一",
            "その他の原因による移転の登記債権金額又は極度金額千分の二",
            "所有権の信託の登記不動産の価額千分の四",
            "先取特権、質権又は抵当権の信託の登記債権金額又は極度金額千分の二",
            "その他の権利の信託の登記不動産の価額千分の二"])

    # 登録免許税法 別表第一（二）第三十二号 (一)〜(九) — RegistrationQualificationFees.lean
    yield ("登録免許税法 別表第一（二）第三十二号 (一)〜(九)（人の資格の登録若しくは認定又は技能証明）↔ RegistrationQualificationFees.lean",
           "342AC0000000035",
           "file", None,
           ["（一）　公認会計士又は外国公認会計士の登録",
            "の公認会計士の登録登録件数一件につき六万円",
            "の外国公認会計士の登録登録件数一件につき六万円",
            "の行政書士の登録登録件数一件につき三万円",
            "政治資金監査人の登録登録件数一件につき一万五千円",
            "の弁護士の登録登録件数一件につき六万円",
            "の外国法事務弁護士の登録登録件数一件につき六万円",
            "の司法書士の登録登録件数一件につき三万円",
            "簡裁訴訟代理等関係業務の認定）の認定認定件数一件につき五千円",
            "の土地家屋調査士の登録登録件数一件につき三万円",
            "民間紛争解決手続代理関係業務の認定）の認定認定件数一件につき五千円",
            "の税理士の登録登録件数一件につき六万円",
            "　技術士の登録登録件数一件につき三万円",
            "　技術士補の登録登録件数一件につき一万五千円",
            "の公認心理師の登録登録件数一件につき一万五千円",
            "（１）　医師又は歯科医師の登録登録件数一件につき六万円",
            "（２）　薬剤師の登録登録件数一件につき三万円",
            "（３）　保健師、助産師、看護師、理学療法士、作業療法士、診療放射線技師、臨床検査技師、視能訓練士、臨床工学技士又は義肢装具士の登録登録件数一件につき九千円",
            "ロ　イ（１）から（３）までに掲げる者に係る登録事項の変更の登録登録件数一件につき千円",
            "（十）　歯科衛生士法",
            "の歯科衛生士の登録登録件数一件につき九千円",
            "の歯科技工士の登録登録件数一件につき九千円",
            "の救急救命士の登録登録件数一件につき九千円",
            "の言語聴覚士の登録登録件数一件につき九千円",
            "（登録）のあん摩マツサージ指圧師、はり師又はきゆう師の登録登録件数一件につき九千円",
            "の柔道整復師の登録登録件数一件につき九千円",
            "の管理栄養士の登録登録件数一件につき一万五千円",
            "の理容師の登録登録件数一件につき九千円",
            "の美容師の登録登録件数一件につき九千円",
            "イ　社会福祉士の登録登録件数一件につき一万五千円",
            "ロ　介護福祉士又は准介護福祉士の登録登録件数一件につき九千円",
            "の精神保健福祉士の登録登録件数一件につき一万五千円",
            "の獣医師の登録登録件数一件につき三万円",
            "獣医仮免状の所有者の登録登録件数一件につき九千円",
            "の愛玩動物看護師の登録登録件数一件につき九千円",
            "（二十一）　社会保険労務士法による社会保険労務士名簿にする登録",
            "の社会保険労務士の登録登録件数一件につき三万円",
            "紛争解決手続代理業務試験に合格した旨の付記申請件数一件につき五千円",
            "（二十二）　作業環境測定法第七条（登録）の作業環境測定士の登録",
            "イ　第一種作業環境測定士の登録登録件数一件につき三万円",
            "ロ　第二種作業環境測定士の登録登録件数一件につき一万五千円",
            "（二十二の二）　職業能力開発促進法（昭和四十四年法律第六十四号）第三十条の十九第一項（キャリアコンサルタントの登録）のキャリアコンサルタントの登録（更新の登録を除く。）登録件数一件につき九千円",
            "（二十三）　計量法（平成四年法律第五十一号）第百二十二条第一項（登録）の計量士の登録登録件数一件につき三万円",
            "（二十三の二）　情報処理の促進に関する法律（昭和四十五年法律第九十号）第十二条第一項（登録）の情報処理安全確保支援士の登録（更新の登録を除く。）登録件数一件につき九千円",
            "（二十四）　弁理士法（平成十二年法律第四十九号）第十七条第一項（登録）の弁理士の登録登録件数一件につき六万円",
            "（二十六）　船舶職員及び小型船舶操縦者法第二十三条の五（登録及び小型船舶操縦免許証）の小型船舶操縦士の登録",
            "イ　一級小型船舶操縦士の登録登録件数一件につき二千円",
            "ロ　二級小型船舶操縦士の登録登録件数一件につき千八百円",
            "ハ　特殊小型船舶操縦士の登録登録件数一件につき千五百円",
            "（二十七）　水先法（昭和二十四年法律第百二十一号）による水先人名簿にする登録",
            "（１）　一級水先人の登録登録件数一件につき六万円",
            "（２）　二級水先人の登録登録件数一件につき三万円",
            "（３）　三級水先人の登録登録件数一件につき一万五千円",
            "（二十八）　海難審判法（昭和二十二年法律第百三十五号）第二十一条第一項（登録）の海事補佐人の登録登録件数一件につき三万円",
            "（二十九）　海事代理士法（昭和二十六年法律第三十二号）第九条第一項（登録）の海事代理士の登録登録件数一件につき三万円",
            "（三十）　航空法（昭和二十七年法律第二百三十一号）第二十二条（航空従事者技能証明）",
            "（三十一）　不動産鑑定士の登録",
            "イ　不動産の鑑定評価に関する法律（昭和三十八年法律第百五十二号）第十五条（登録）の不動産鑑定士の登録登録件数一件につき六万円",
            "（三十二）　建築士法（昭和二十五年法律第二百二号）第五条第一項（登録）の一級建築士の登録登録件数一件につき六万円",
            "（三十三）　建築基準法（昭和二十五年法律第二百一号）第七十七条の五十八第一項（登録）の建築基準適合判定資格者の登録又は同法第七十七条の六十六第一項（構造計算適合判定資格者の登録）の構造計算適合判定資格者の登録",
            "イ　一級建築基準適合判定資格者の登録登録件数一件につき一万円",
            "ロ　二級建築基準適合判定資格者の登録登録件数一件につき五千円",
            "ハ　構造計算適合判定資格者の登録登録件数一件につき一万円",
            "（三十四）　マンションの管理の適正化の推進に関する法律（平成十二年法律第百四十九号）第三十条第一項（登録）のマンション管理士の登録登録件数一件につき九千円",
            "（三十五）　測量法（昭和二十四年法律第百八十八号）第四十九条第一項（測量士及び測量士補の登録）の測量士又は測量士補の登録",
            "イ　測量士の登録登録件数一件につき三万円",
            "ロ　測量士補の登録登録件数一件につき一万五千円",
            "三十二の二　認定匿名加工医療情報作成事業者、認定仮名加工医療情報作成事業者、認定仮名加工医療情報利用事業者又は認定医療情報等取扱受託事業者の認定",
            "の認定匿名加工医療情報作成事業者の認定認定件数一件につき十五万円",
            "の認定仮名加工医療情報作成事業者の認定認定件数一件につき十五万円",
            "の認定仮名加工医療情報利用事業者の認定認定件数一件につき十五万円",
            "の認定医療情報等取扱受託事業者の認定認定件数一件につき十五万円",
            "三十三　認定個人情報保護団体の認定個人情報の保護に関する法律（平成十五年法律第五十七号）第四十七条第一項（認定）の認定個人情報保護団体の認定（政令で定めるものに限る。）認定件数一件につき九万円",
            "三十四　警備員等に係る登録講習機関の登録警備業法（昭和四十七年法律第百十七号）第二十三条第三項（登録講習機関の登録）の登録（更新の登録を除く。）登録件数一件につき九万円",
            "三十四の二　インターネット異性紹介事業者に係る登録誘引情報提供機関の登録インターネット異性紹介事業を利用して児童を誘引する行為の規制等に関する法律（平成十五年法律第八十三号）第十八条第一項（登録誘引情報提供機関の登録）の登録誘引情報提供機関の登録登録件数一件につき一万五千円",
            "三十四の三　カジノ事業若しくはカジノ施設供用事業の免許、カジノ関連機器等製造業等の許可又はカジノ関連機器等外国製造業の認定",
            "（一）　特定複合観光施設区域整備法（平成三十年法律第八十号）第三十九条（免許等）のカジノ事業の免許（更新の免許を除く。）免許件数一件につき十五万円",
            "（二）　特定複合観光施設区域整備法第百二十四条（免許）のカジノ施設供用事業の免許（更新の免許を除く。）免許件数一件につき十五万円",
            "（三）　特定複合観光施設区域整備法第百四十三条第一項（許可）のカジノ関連機器等製造業、カジノ関連機器等輸入業、カジノ関連機器等販売業又はカジノ関連機器等修理業の許可（更新の許可を除く。）許可件数一件につき十五万円",
            "（四）　特定複合観光施設区域整備法第百五十条第一項（カジノ関連機器等外国製造業の認定）のカジノ関連機器等外国製造業の認定（更新の認定を除く。）認定件数一件につき十五万円",
               "三十六の二　電子決済等取扱業者等の登録又は認定電子決済等取扱事業者協会等の認定",
            "（一）　銀行法第五十二条の六十の三（登録）の電子決済等取扱業者の登録登録件数一件につき十五万円",
            "（二）　信用金庫法第八十五条の三第一項（登録）の信用金庫電子決済等取扱業者の登録登録件数一件につき十五万円",
            "（三）　協同組合による金融事業に関する法律第六条の四の三第一項（信用協同組合電子決済等取扱業の登録）の信用協同組合電子決済等取扱業者の登録登録件数一件につき十五万円",
            "（四）　銀行法第五十二条の六十の二十五（認定電子決済等取扱事業者協会の認定）の認定電子決済等取扱事業者協会の認定認定件数一件につき十五万円",
            "（五）　信用金庫法第八十五条の三の四（認定信用金庫電子決済等取扱事業者協会の認定）の認定信用金庫電子決済等取扱事業者協会の認定認定件数一件につき十五万円",
            "（六）　協同組合による金融事業に関する法律第六条の四の六（認定信用協同組合電子決済等取扱事業者協会の認定）の認定信用協同組合電子決済等取扱事業者協会の認定認定件数一件につき十五万円",
            "三十六の三　電子決済等代行業者等の登録又は認定電子決済等代行事業者協会等の認定",
            "（一）　銀行法第五十二条の六十一の二（登録）の電子決済等代行業者の登録登録件数一件につき九万円",
            "（二）　信用金庫法第八十五条の四第一項（登録）の信用金庫電子決済等代行業者の登録登録件数一件につき九万円",
            "（三）　労働金庫法第八十九条の五第一項（登録）の労働金庫電子決済等代行業者の登録登録件数一件につき九万円",
            "（四）　協同組合による金融事業に関する法律第六条の五の二第一項（信用協同組合電子決済等代行業の登録）の信用協同組合電子決済等代行業者の登録登録件数一件につき九万円",
            "（五）　銀行法第五十二条の六十一の十九（認定電子決済等代行事業者協会の認定）の認定電子決済等代行事業者協会の認定認定件数一件につき十五万円",
            "（六）　信用金庫法第八十五条の九（認定信用金庫電子決済等代行事業者協会の認定）の認定信用金庫電子決済等代行事業者協会の認定認定件数一件につき十五万円",
            "（七）　労働金庫法第八十九条の十（認定労働金庫電子決済等代行事業者協会の認定）の認定労働金庫電子決済等代行事業者協会の認定認定件数一件につき十五万円",
            "（八）　協同組合による金融事業に関する法律第六条の五の七（認定信用協同組合電子決済等代行事業者協会の認定）の認定信用協同組合電子決済等代行事業者協会の認定認定件数一件につき十五万円",
            "三十七　保険会社等の事業等に係る免許、登録若しくは認可、保険仲立人若しくは特定保険募集人の登録又は保険持株会社に係る認可",
            "（一）　保険業法第三条第一項（免許）、第百八十五条第一項（免許）又は第二百十九条第一項（免許）の規定による保険業の新規免許免許件数一件につき十五万円",
            "（二）　保険業法第二百七十二条第一項（登録）の少額短期保険業者の登録登録件数一件につき十五万円",
            "（三）　保険業法等の一部を改正する法律（平成十七年法律第三十八号）附則第二条第一項（特定保険業を行つていた一般社団法人等に関する特例）の特定保険業の認可（国の行政機関による認可として政令で定めるものに限る。）認可件数一件につき十五万円",
            "（四）　保険業法第二百八十六条（登録）の保険仲立人の登録登録件数一件につき九万円",
            "（五）　保険業法第二百七十六条の特定保険募集人の登録（同法第二条第二十四項に規定する所属保険会社等からの委託又は同法第二百七十五条第三項に規定する保険募集再委託者からの再委託（一時的な必要に基づき期限を付して行われる委託又は再委託で財務省令で定めるものを除く。）を受けた者に係るものに限る。）登録件数一件につき一万五千円",
            "（六）　保険業法第九十九条第七項（業務の範囲等）の保険金信託業務の認可認可件数一件につき十五万円",
            "（七）　保険業法第二百七十一条の十八第一項又は第三項ただし書（保険持株会社に係る認可等）の認可認可件数一件につき十五万円",
            "三十八　信託会社若しくは外国信託会社の信託業の免許若しくは登録又は自己信託に係る事務に関する事業を行う者、特定大学技術移転事業承認事業者若しくは信託契約代理店の登録",
            "（一）　信託業法（平成十六年法律第百五十四号）第三条（免許）又は第五十三条第一項（免許）の規定による信託業の免許免許件数一件につき十五万円",
            "（二）　信託業法第七条第一項（登録）の管理型信託会社の登録（更新の登録を除く。）登録件数一件につき十五万円",
            "（三）　信託業法第五十四条第一項（登録）の管理型外国信託会社の登録（更新の登録を除く。）登録件数一件につき十五万円",
            "（四）　信託業法第五十条の二第一項（信託法第三条第三号に掲げる方法によつてする信託についての特例）の自己信託に係る事務に関する事業の登録（更新の登録を除く。）登録件数一件につき十五万円",
            "（五）　信託業法第五十二条第一項（特定大学技術移転事業に係る信託についての特例）の特定大学技術移転事業承認事業者の登録登録件数一件につき十五万円",
            "（六）　信託業法第六十七条第一項（登録）の信託契約代理店の登録登録件数一件につき九万円",
            "三十九　担保付社債に関する信託事業の免許担保付社債信託法第三条（免許）の担保付社債に関する信託事業の免許免許件数一件につき十五万円",
            "三十九の二　企業価値担保権に関する信託業務の免許事業性融資の推進等に関する法律（令和六年法律第五十二号）第三十二条（免許）の企業価値担保権に関する信託業務の免許免許件数一件につき十五万円",
            "四十　金融商品市場の開設の免許、国際協力排出削減量に係る取引を行う市場の開設等の認可、組織変更の認可、店頭売買有価証券市場の開設の認可、外国市場取引の認可、金融商品取引所持株会社に係る認可、認定金融商品取引業協会若しくは認定投資者保護団体の認定又は自主規制業務の認可",
            "（一）　金融商品取引法第八十条第一項（免許）の金融商品市場の開設の免許免許件数一件につき十五万円",
            "（二）　金融商品取引法第八十七条の二第一項ただし書（国際協力排出削減量に係る取引を行う市場の開設等の認可）の認可（同項ただし書の商品先物取引をするために必要な市場の開設の業務又は金融商品取引所グループ若しくは金融商品取引所持株会社グループに属する二以上の会社（金融商品会員制法人を含む。）に共通する業務に係るものを除く。）認可件数一件につき十五万円",
            "（三）　金融商品取引法第百一条の十七第一項（組織変更の認可）の組織変更の認可認可件数一件につき十五万円",
            "（四）　金融商品取引法第六…159681 tokens truncated…の八十五以上であるもの"])

    yield ("自動車重量税法施行令 art.5(2)（記録重量二以上は最重のもの）↔ HeaviestRecordedWeight.lean",
           "346CO0000000275", "article", "第五条", ["当該自動車検査証に記録される車両総重量が二以上あるときは、そのうちの最も重いものとする"])

    yield ("航空機燃料譲与税法施行規則 art.4(8)（世帯数〇・七下限）↔ HouseholdCorrectionFloor07.lean",
           "347M50000008026", "article", "第四条", ["前年度の世帯数に〇・七を乗じて得た数に満たず、かつ、当該前年度の世帯数から当該補正世帯数を控除して得た数が千を超える場合には"])
    yield ("HouseholdCorrectionFloor07 exact queue unit ↔ HouseholdCorrectionFloor07.lean",
           "347M50000008026", "article", "第四条", ["前二項の規定により補正された世帯数（以下この項において「補正世帯数」という。）が、第六項からこの項までの規定により補正された前年度の世帯数に〇・七を乗じて得た数に満たず、かつ、当該前年度の世帯数から当該補正世帯数を控除して得た数が千を超える場合には、当該補正世帯数は、当該前年度の世帯数に〇・七を乗じて得た数とするものとする。"])

    # 所得税法施行令 art. 185 — InheritedAnnuityRatioAtMost50.lean (50%以下)
    yield ("所得税法施行令 art. 185（確定年金50%以下）↔ InheritedAnnuityRatioAtMost50.lean",
           "340CO0000000096", "file", None,
           ["相続税評価割合が百分の五十以下の確定年金"])

    # 所得税法施行令 art. 185 — InheritedAnnuityRatioOver50.lean (50%超)
    yield ("所得税法施行令 art. 185（相続税評価割合50%超）↔ InheritedAnnuityRatioOver50.lean",
           "340CO0000000096", "file", None,
           ["相続税評価割合が百分の五十を超える確定年金"])

    # 所得税法施行令 art. 73 — LoanBalanceRatioAtMost15.lean (15%以下)
    yield ("所得税法施行令 art. 73（貸付金残額15%以下）↔ LoanBalanceRatioAtMost15.lean",
           "340CO0000000096", "file", None,
           ["資産総額のうちに当該貸付金の残額の合計額の占める割合が常時百分の十五以下であること。"])

    # 地方税法 art.72の24の2(1) — LocalTaxInsuranceBusinessBase24Percent.lean
    yield ("地方税法 art.72の24の2(1)（収入保険料×24%）↔ LocalTaxInsuranceBusinessBase24Percent.lean",
           "325AC0000000226",
           "file", None,
           ["個人保険（第三号に規定する団体保険以外の保険をいう。次号において同じ。）のうち同号に規定する貯蓄保険以外のものにあつては、各事業年度の収入保険料（再保険料として収入する保険料を除く。以下この項において同じ。）に百分の二十四を乗じて得た金額"])

    # 租税特別措置法施行令 art. 40の8 — MedicalCorpCapitalOver50.lean (出資50%超)
    yield ("租税特別措置法施行令 art. 40_8（医療法人出資50%超）↔ MedicalCorpCapitalOver50.lean",
           "332CO0000000043", "file", None,
           ["当該医療法人の出資の総額の百分の五十を超える金額"])

    # 半島振興法不均一課税省令 art.1(1)(1)ロ — PeninsulaSpecialDepreciationCostFloor5M.lean
    yield ("半島振興法不均一課税省令 第一条(1)(1)ロ（取得価額五百万円以上）↔ PeninsulaSpecialDepreciationCostFloor5M.lean",
           "407M50000008016", "article", "第一条",
           ["五百万円以上のもの"])

    yield ("電源開発促進税法 art.12（罰金上限＝max(五十万円,相当金額)）↔ PowerDevelopmentTaxPenalty.lean",
           "349AC0000000079", "article", "第十二条", ["五十万円を超え当該電源開発促進税に相当する金額以下"])

    # 租税特別措置法施行令 art. 43の2 — PublicFacilityAreaAtLeast10.lean (10%以上)
    yield ("租税特別措置法施行令 art. 43_2（公共施設面積10%以上）↔ PublicFacilityAreaAtLeast10.lean",
           "332CO0000000043", "file", None,
           ["公共施設面積割合が百分の十以上であること。"])

    # 租税特別措置法 art. 37の3 — RateReading20To10.lean (20→10)
    yield ("租税特別措置法 art. 37_3（20→10読み替え）↔ RateReading20To10.lean",
           "332AC0000000026", "file", None,
           ["第一項各号中「百分の二十」とあるのは、「百分の十」とする。"])

    # 租税特別措置法 art. 37の3 — RateReading20To25.lean (20→25)
    yield ("租税特別措置法 art. 37_3（20→25読み替え）↔ RateReading20To25.lean",
           "332AC0000000026", "file", None,
           ["第一項各号中「百分の二十」とあるのは、「百分の二十五」とする。"])

    # 復興特別法人税政令 art.3(3) — ReconstructionCorpTaxMonthFloor.lean
    yield ("復興特別法人税政令 第三条(3)（一月未満端数切捨て）↔ ReconstructionCorpTaxMonthFloor.lean",
           "424CO0000000017", "article", "第三条",
           ["前項の月数は、暦に従って計算し、一月に満たない端数を生じたときは、これを切り捨てる。"])

    # 租税特別措置法施行令 art. 33の3 — ReserveAccumulationOver50UpTo75.lean (50-75%)
    yield ("租税特別措置法施行令 art. 33_3（準備金50-75%）↔ ReserveAccumulationOver50UpTo75.lean",
           "332CO0000000043", "file", None,
           ["異常危険準備金累積割合が百分の五十を超え百分の七十五以下の場合"])

    # 関税暫定措置法 art. 7の4 — TriggerPriceGapOver75Percent.lean (75%超)
    yield ("関税暫定措置法 art. 7_4（差額75%超）↔ TriggerPriceGapOver75Percent.lean",
           "335AC0000000036", "file", None,
           ["発動基準価格と課税価格との差額が発動基準価格に百分の七十五を乗じて得た金額を超える場合"])

# 公布の日から六月を超えない範囲内で施行 — EnforcementWithinSixMonths.lean
    yield ("地方税法 art. 1（公布の日から六月を超えない範囲内で施行）↔ EnforcementWithinSixMonths.lean",
           "325AC0000000226",
           "file", None,
           ["ただし、附則第二十一条から第五十五条までの規定は、公布の日から起算して六月を超えない範囲内において政令で定める日から施行する。"])

    # 公布の日から九月を超えない範囲内で施行 — EnforcementWithinNineMonths.lean
    yield ("地方税法 art. 1（公布の日から九月を超えない範囲内で施行）↔ EnforcementWithinNineMonths.lean",
           "325AC0000000226",
           "file", None,
           ["ただし、附則第十三条から第二十四条までの規定は、公布の日から起算して九月を超えない範囲内において政令で定める日から施行する。"])

    # 工業生産設備の減価償却資産取得価額 三千二百万円超 — IndustrialEquipmentCost32M.lean
    yield ("地方税法施行令 art. 54_13（工業生産設備の減価償却資産取得価額 三千二百万円超）↔ IndustrialEquipmentCost32M.lean",
           "325CO0000000245",
           "file", None,
           ["一の工業生産設備で、これを構成する減価償却資産の取得価額の合計額が三千二百万円を超えるもの"])

    # 一日当たり平均利用者数 十万人以上 — StationDailyUsers100k.lean
    yield ("地方税法施行令 art. 11（一日当たり平均利用者数 十万人以上）↔ StationDailyUsers100k.lean",
           "325CO0000000245",
           "file", None,
           ["当該事業の開始の日の属する年度の前年度の一日当たりの平均的な利用者の人数が十万人以上である駅若しくは停留場（以下この号において「特定駅等」という。）又は特定駅等からの距離が百キロメートル以内の駅若しくは停留場において実施される事業"])

    # 揮発油税法 art. 10 — GasolineTransferPayable.lean
    yield ("揮発油税法 art. 10（移出に係る納付すべき税額）↔ GasolineTransferPayable.lean",
           "332AC0000000055",
           "file", None,
           ["第六号に掲げる揮発油税額から前号に掲げる揮発油税額を控除した金額に相当する揮発油税額（以下「移出に係る納付すべき税額」という。）"])

    yield ("租税特別措置法施行令 art. 40_8（医療法人出資50%超）↔ MedicalCorpCapitalOver50.lean",
           "332CO0000000043", "file", None,
           ["当該医療法人の出資の総額の百分の五十を超える金額"])

    yield ("半島振興法不均一課税省令 第一条(1)(1)ロ（取得価額五百万円以上）↔ PeninsulaSpecialDepreciationCostFloor5M.lean",
           "407M50000008016", "article", "第一条",
           ["五百万円以上のもの"])

    yield ("電源開発促進税法 art.12（罰金上限＝max(五十万円,相当金額)）↔ PowerDevelopmentTaxPenalty.lean",
           "349AC0000000079", "article", "第十二条", ["五十万円を超え当該電源開発促進税に相当する金額以下"])

    yield ("租税特別措置法施行令 art. 43_2（公共施設面積10%以上）↔ PublicFacilityAreaAtLeast10.lean",
           "332CO0000000043", "file", None,
           ["公共施設面積割合が百分の十以上であること。"])

    yield ("租税特別措置法 art. 37_3（20→10読み替え）↔ RateReading20To10.lean",
           "332AC0000000026", "file", None,
           ["第一項各号中「百分の二十」とあるのは、「百分の十」とする。"])

    yield ("租税特別措置法 art. 37_3（20→25読み替え）↔ RateReading20To25.lean",
           "332AC0000000026", "file", None,
           ["第一項各号中「百分の二十」とあるのは、「百分の二十五」とする。"])

    yield ("復興特別法人税政令 第三条(3)（一月未満端数切捨て）↔ ReconstructionCorpTaxMonthFloor.lean",
           "424CO0000000017", "article", "第三条",
           ["前項の月数は、暦に従って計算し、一月に満たない端数を生じたときは、これを切り捨てる。"])

    yield ("租税特別措置法施行令 art. 33_3（準備金50-75%）↔ ReserveAccumulationOver50UpTo75.lean",
           "332CO0000000043", "file", None,
           ["異常危険準備金累積割合が百分の五十を超え百分の七十五以下の場合"])

    yield ("関税暫定措置法 art. 7_4（差額75%超）↔ TriggerPriceGapOver75Percent.lean",
           "335AC0000000036", "file", None,
           ["発動基準価格と課税価格との差額が発動基準価格に百分の七十五を乗じて得た金額を超える場合"])

    yield ("揮発油税法 art. 10（移出に係る納付すべき税額）↔ GasolineTransferPayable.lean",
           "332AC0000000055",
           "file", None,
           ["第六号に掲げる揮発油税額から前号に掲げる揮発油税額を控除した金額に相当する揮発油税額（以下「移出に係る納付すべき税額」という。）"])

    # CityPlanningTaxRateCeiling03.lean - restored registered check (dropped by concurrent merge)
    yield ("CityPlanningTaxRateCeiling03.lean restored transcription check",
           "325AC0000000226", "file", None,
           ["\u90fd\u5e02\u8a08\u753b\u7a0e\u306e\u7a0e\u7387\u306f\u3001\u767e\u5206\u306e\u3007\u30fb\u4e09\u3092\u8d85\u3048\u308b\u3053\u3068\u304c\u3067\u304d\u306a\u3044\u3002"])

    # LocalTaxBracket195To330.lean - restored registered check (dropped by concurrent merge)
    yield ("LocalTaxBracket195To330.lean restored transcription check",
           "325AC0000000226", "file", None,
           ["\u767e\u4e5d\u5341\u4e94\u4e07\u5186\u3092\u8d85\u3048\u4e09\u767e\u4e09\u5341\u4e07\u5186\u4ee5\u4e0b\u306e\u91d1\u984d"])

    # 地方税法 art. 702の4 — CityPlanningTaxRateCeiling03.lean (0.3%上限)
    yield ("地方税法 art. 702_4（都市計画税0.3%上限）↔ CityPlanningTaxRateCeiling03.lean",
           "325AC0000000226", "file", None,
           ["都市計画税の税率は、百分の〇・三を超えることができない。"])

    # 地方税法 art. 37の2 — LocalTaxBracket195To330.lean (195万超330万以下)
    yield ("地方税法 art. 37_2（195万超330万以下）↔ LocalTaxBracket195To330.lean",
           "325AC0000000226", "file", None,
           ["百九十五万円を超え三百三十万円以下の金額"])

    # 地方税法 art. 37の2 — LocalTaxBracketAtMost195.lean (195万以下)
    yield ("地方税法 art. 37_2（195万以下）↔ LocalTaxBracketAtMost195.lean",
           "325AC0000000226", "file", None,
           ["百九十五万円以下の金額"])

    # 地方税法 art. 37の2 — LocalTaxBracket900To1800.lean (900万超1800万以下)
    yield ("地方税法 art. 37_2（900万超1800万以下）↔ LocalTaxBracket900To1800.lean",
           "325AC0000000226", "file", None,
           ["九百万円を超え千八百万円以下の金額"])

    # 地方税法 art. 37の2 — LocalTaxBracket330To695.lean (330万超695万以下)
    yield ("地方税法 art. 37_2（330万超695万以下）↔ LocalTaxBracket330To695.lean",
           "325AC0000000226", "file", None,
           ["三百三十万円を超え六百九十五万円以下の金額"])

    # 地方税法 art. 37の2 — LocalTaxBracket695To900.lean (695万超900万以下)
    yield ("地方税法 art. 37_2（695万超900万以下）↔ LocalTaxBracket695To900.lean",
           "325AC0000000226", "file", None,
           ["六百九十五万円を超え九百万円以下の金額"])

    # 租税特別措置法 art. 90の12 — EnergyEfficiency75Pct.lean (75%)
    yield ("租税特別措置法 art. 90_12（効率75%以上）↔ EnergyEfficiency75Pct.lean",
           "332AC0000000026", "file", None,
           ["エネルギー消費効率が令和十二年度基準エネルギー消費効率に百分の七十五を乗じて得た数値以上であること。"])

    # 租税特別措置法 art. 90の12 — EnergyEfficiency70Pct.lean (70%)
    yield ("租税特別措置法 art. 90_12（効率70%以上）↔ EnergyEfficiency70Pct.lean",
           "332AC0000000026", "file", None,
           ["エネルギー消費効率が令和十二年度基準エネルギー消費効率に百分の七十を乗じて得た数値以上であること。"])

    yield ("沖縄復帰国税省令 art. 20（課税標準数量の差額）↔ OkinawaTaxableQuantityResidual.lean",
           "347M50000040042",
           "file", None,
           ["第一号の数量から前号の数量を控除した数量（以下この項において「課税標準数量」という。）"])

    # 租税特別措置法 art. 90の12 — EnergyEfficiency105Pct.lean (105%)
    yield ("租税特別措置法 art. 90_12（効率105%以上）↔ EnergyEfficiency105Pct.lean",
           "332AC0000000026", "file", None,
           ["エネルギー消費効率が令和四年度基準エネルギー消費効率に百分の百五を乗じて得た数値以上であること。"])

    # 租税特別措置法施行令 art. 51の2 — EnergyEfficiency116Pct.lean (116%)
    yield ("租税特別措置法施行令 art. 51_2（効率116%以上）↔ EnergyEfficiency116Pct.lean",
           "332CO0000000043", "file", None,
           ["エネルギー消費効率が令和二年度基準エネルギー消費効率に百分の百十六を乗じて得た数値以上であること。"])

    # CustomsTariffArt16DelegatedExemption.lean - NORM|6868ae3d... (関税定率法 art.16(1) DELEGATION, law 143AC0000000054)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("customs tariff law art.16 delegated exemption - CustomsTariffArt16DelegatedExemption.lean",
           "143AC0000000054",
           "file", None,
           ["\u5de6\u306e\u5404\u53f7\u306b\u63b2\u3052\u308b\u8ca8\u7269\u3067\u8f38\u5165\u3055\u308c\u308b\u3082\u306e\u306b\u3064\u3044\u3066\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3068\u3053\u308d\u306b\u3088\u308a\u3001\u305d\u306e\u95a2\u7a0e\u3092\u514d\u9664\u3059\u308b\u3002"])

    # DisasterReliefOrderArt9FollowingItemsGovernance.lean - NORM|d0cb856a... (災害政令 art.9(3) DELEGATION, law 322CO0000000268)
    # Whole-law locator; needle is unique in the pinned ordinance.
    yield ("disaster relief order art.9 following-items governance - DisasterReliefOrderArt9FollowingItemsGovernance.lean",
           "322CO0000000268",
           "file", None,
           ["\u524d\u4e8c\u9805\u306e\u898f\u5b9a\u3092\u9069\u7528\u3059\u308b\u5834\u5408\u306b\u304a\u3044\u3066\u306f\u3001\u6b21\u306e\u5404\u53f7\u306e\u5b9a\u3081\u308b\u3068\u3053\u308d\u306b\u3088\u308b\u3002"])

    # 不当廉売関税 art. 4(1) — GeneralTariffLowerRate.lean
    yield ("不当廉売関税 art. 4（別表・条約の低い税率）↔ GeneralTariffLowerRate.lean",
           "414CO0000000262",
           "file", None,
           ["特定貨物に課する不当廉売関税及び一般税率（法の別表の税率及び条約に規定する税率のうちいずれか低いものをいう。）による関悦については、それぞれ別個の関税として関税法（昭和二十九年法律第六十一号）第二章の規定を適用する。"])

    # 国外送金等調書施行規則 art.4(4)(3)ハ — DocumentAgeSixMonthCap.lean
    yield ("国外送金等調書施行規則 第四条(4)(3)ハ（提示日前六月以内作成）↔ DocumentAgeSixMonthCap.lean",
           "409M50000040096", "article", "第四条",
           ['官公署から発行され、又は発給された書類その他これらに類するもの（金融機関の営業所等の長に提示する日前六月以内に作成されたもの（有効期間又は有効期限のあるものにあっては、金融機関の営業所等の長に提示する日において有効なもの）に限り、法人番号通知書、法人番号印刷書類並びにイ及びロに掲げる書類を除く。）'])

    # InheritanceTaxArt1_2TermDefinitionSource.lean - NORM|5535e9d6... (相続税法 art.1の2(1) DELEGATION, law 325AC0000000073)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("inheritance tax art.1_2 term definition source - InheritanceTaxArt1_2TermDefinitionSource.lean",
           "325AC0000000073",
           "file", None,
           ["\u3053\u306e\u6cd5\u5f8b\u306b\u304a\u3044\u3066\u3001\u6b21\u306e\u5404\u53f7\u306b\u63b2\u3052\u308b\u7528\u8a9e\u306e\u610f\u7fa9\u306f\u3001\u5f53\u8a72\u5404\u53f7\u306b\u5b9a\u3081\u308b\u3068\u3053\u308d\u306b\u3088\u308b\u3002"])

    # 国際観光旅客税法 art. 25(1) — TouristTaxPenaltyBounds.lean
    yield ("国際観光旅客税法 art. 25（一年/五十万円の罰則上限）↔ TouristTaxPenaltyBounds.lean",
           "430AC0000000016",
           "file", None,
           ["次の各号のいずれかに該当する者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。"])

    # 法人税法施行令 art. 12(1) — OrganizationChangeNetAssets.lean
    yield ("法人税法施行令 art. 12（組織変更会社の純資産額）↔ OrganizationChangeNetAssets.lean",
           "342M50000040037",
           "file", None,
           ["組織変更をする会社の当該組織変更の直前における資産の額から負債の額を控除した額（当該控除した額がイに掲げる額以下である場合にあつては、イに掲げる額）"])

    # 復興特別法人税省令 art.1(1)(4) — ResidualDistributionOneMonth.lean
    yield ("復興特別法人税省令 第一条(1)(4)（残余財産分配 一月以内）↔ ResidualDistributionOneMonth.lean",
           "424M60000040007", "article", "第一条",
           ['当該課税事業年度が残余財産の確定の日の属する課税事業年度である場合において、当該課税事業年度終了の日の翌日から一月以内に残余財産の最後の分配又は引渡しが行われるときは、その分配又は引渡しが行われる日'])

    # InheritanceTaxArt26_2CouncilDelegation.lean - NORM|71d63ade... (相続税法 art.26の2(5) DELEGATION, law 325AC0000000073)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("inheritance tax art.26_2 council delegation - InheritanceTaxArt26_2CouncilDelegation.lean",
           "325AC0000000073",
           "file", None,
           ["\u524d\u4e8c\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u571f\u5730\u8a55\u4fa1\u5be9\u8b70\u4f1a\u306e\u7d44\u7e54\u53ca\u3073\u904b\u55b6\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # CustomsTariffArt15Item3_2FriendshipDonationException.lean - NORM|d011e614... (関税定率法 art.15(1) item3の2 EXCEPTION, law 143AC0000000054)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("customs tariff law art.15 item3_2 friendship donation exception - CustomsTariffArt15Item3_2FriendshipDonationException.lean",
           "143AC0000000054",
           "file", None,
           ["\u524d\u4e09\u53f7\u306b\u8a72\u5f53\u3059\u308b\u3082\u306e\u3092\u9664\u304d\u3001\u56fd\u969b\u89aa\u5584\u306e\u305f\u3081\u3001\u56fd\u53c8\u306f\u5730\u65b9\u516c\u5171\u56e3\u4f53\u306b\u305d\u306e\u7528\u306b\u4f9b\u3059\u308b\u3082\u306e\u3068\u3057\u3066\u5bc4\u8d08\u3055\u308c\u308b\u7269\u54c1"])

    # 関税定率法施行令 art. 2の4(2) — OverseasMarketPriceCeiling.lean
    yield ("関税定率法施行令 art. 2_4（海外市価三万円以下）↔ OverseasMarketPriceCeiling.lean",
           "344M50000040016",
           "file", None,
           ["一個（現に使用中のもので海外市価（外国においてその物品を購入する際に支払われた又は支払われるべき価格をいう。以下この条において同じ。）三万円以下のものに限る。次号において同じ。）"])

    # 関税法意見申請手続規則 art.2(3)(1) — OpinionApplicantDocumentWindowThreeMonths.lean
    yield ("関税法意見申請手続規則 第二条(3)(1)（個人 三月以内書類）↔ OpinionApplicantDocumentWindowThreeMonths.lean",
           "418M60000400006", "article", "第二条",
           ['意見申請者が個人である場合にあっては、申請の日前三月以内に作成された戸籍の謄本若しくは抄本又は住民票の写し'])

    # InheritanceTaxArt6RefundReading.lean - NORM|6a9778cb... (相続税法 art.6(2) READING, law 325AC0000000073)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("inheritance tax art.6 refund reading - InheritanceTaxArt6RefundReading.lean",
           "325AC0000000073",
           "file", None,
           ["\u524d\u9805\u306e\u898f\u5b9a\u306f\u3001\u5b9a\u671f\u91d1\u7d66\u4ed8\u5951\u7d04\u306b\u3064\u3044\u3066\u8fd4\u9084\u91d1\u305d\u306e\u4ed6\u3053\u308c\u306b\u6e96\u305a\u308b\u3082\u306e\u306e\u53d6\u5f97\u304c\u3042\u3064\u305f\u5834\u5408\u306b\u3064\u3044\u3066\u6e96\u7528\u3059\u308b\u3002"])

    # 租税特別措置法施行令 art. 21の17の2(2) — PatentTransferRatio.lean
    yield ("租税特別措置法施行令 art. 21_17_2（取引数-1の割合）↔ PatentTransferRatio.lean",
           "332M50000040015",
           "file", None,
           ["当該金額に取引数（当該特許権譲渡等取引及び当該特定特許権等に係る他の特許権譲渡等取引の数をいう。以下この号において同じ。）から一を控除した数が取引数のうちに占める割合を乗じて計算した金額"])

    # InheritanceTaxArt15ActualChildDeeming.lean - NORM|3a29e954... (相続税法 art.15(3) DEEMING, law 325AC0000000073)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("inheritance tax art.15 actual child deeming - InheritanceTaxArt15ActualChildDeeming.lean",
           "325AC0000000073",
           "file", None,
           ["\u524d\u9805\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u3064\u3044\u3066\u306f\u3001\u6b21\u306b\u63b2\u3052\u308b\u8005\u306f\u5b9f\u5b50\u3068\u307f\u306a\u3059\u3002"])

    yield ("地価税法 art. 18（底地割合による三万円計算）↔ LeaseholdLandShare.lean",
           "403AC0000000069",
           "file", None,
           ["借地権等が設定されている場合において、当該土地等が借地権等以外のもの（以下この号において「底地」という。）であるとき。　三万円に当該底地の価額が更地の価額のうちに占める割合を乗じて計算した金額"])

    # 特別法人事業税施行令 附則2(1)(1) — SpecialCorpBusinessTaxZeroFloor.lean
    yield ("特別法人事業税施行令 附則第二条(1)(1)（零下限）↔ SpecialCorpBusinessTaxZeroFloor.lean",
           "431CO0000000089", "file", None,
           ['特別法人事業税に係る払込予定額から特別法人事業税に係る還付金等に相当する額を控除した額（当該額が零を下回る場合には、零とする。）'])

    # 国税収納金整理資金施行令 art. 22(1) — DelinquencyCostNet.lean
    yield ("国税収納金整理資金施行令 art. 22（滞納処分費残額の雑収入）↔ DelinquencyCostNet.lean",
           "329CO0000000051",
           "file", None,
           ["滞納処分費の収納済額及び滞納処分費に係る返納金（過誤納金の還付金等に係るものに限る。）の収納済額の合計額から滞納処分費に係る支払決定済額を控除した金額は、一般会計の雑収入とする。"])

    # CustomsTariffArt8UnfairSalesDutyObligor.lean - NORM|c28c6f86... (関税定率法 art.8(3) EFFECT, law 143AC0000000054)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("customs tariff law art.8 unfair-sales duty obligor - CustomsTariffArt8UnfairSalesDutyObligor.lean",
           "143AC0000000054",
           "file", None,
           ["\u524d\u9805\u306e\u4e0d\u5f53\u5ec9\u58f2\u95a2\u7a0e\u306f\u3001\u5f53\u8a72\u4e0d\u5f53\u5ec9\u58f2\u95a2\u7a0e\u3092\u8ab2\u3055\u308c\u308b\u3053\u3068\u3068\u306a\u308b\u8ca8\u7269\u306e\u8f38\u5165\u8005\u304c\u7d0d\u3081\u308b\u7fa9\u52d9\u304c\u3042\u308b\u3082\u306e\u3068\u3059\u308b\u3002"])

    # 特定貨物 art. 5 — SeparateTariffApplication.lean
    yield ("特定貨物 第五条（一般関税・報復関税の別個適用）↔ SeparateTariffApplication.lean (parallel separate tariffs)",
           "417CO0000000289", "article", "第五条",
           ["特定貨物に課する一般関税及び報復関税については、それぞれ別個の関税として関税法第二章の規定を適用する。"])

    # 租税特別措置法施行令 art. 22の8 — OpenSpaceRatioAtLeast20.lean (20%以上)
    yield ("租税特別措置法施行令 art. 22_8（開放空地20%以上）↔ OpenSpaceRatioAtLeast20.lean",
           "332CO0000000043", "file", None,
           ["日常一般に開放された空地の部分の面積の当該敷地の面積に対する割合が百分の二十以上であること。"])

    # 相互主義非課税法施行令 art. 7 — DomesticRealEstateRatioAtLeast50.lean (50%以上)
    yield ("相互主義非課税法施行令 art. 7（国内不動産50%以上）↔ DomesticRealEstateRatioAtLeast50.lean",
           "337CO0000000227", "file", None,
           ["国内不動産の価額の合計額の占める割合が百分の五十以上である法人の株式"])

    # 租税特別措置法施行令 art. 25の18の3 — TransferPriceAtMost120.lean (120%以下)
    yield ("租税特別措置法施行令 art. 25_18_3（移転価格120%以下）↔ TransferPriceAtMost120.lean",
           "332CO0000000043", "file", None,
           ["当該独立企業間価格とみなされる金額が当該対価の額とした額に百分の百二十を乗じて計算した金額を超えない場合"])

    # 租税特別措置法施行令 art. 25の18の3 — TransferPriceAtLeast80.lean (80%以上)
    yield ("租税特別措置法施行令 art. 25_18_3（移転価格80%以上）↔ TransferPriceAtLeast80.lean",
           "332CO0000000043", "file", None,
           ["当該独立企業間価格とみなされる金額が当該対価の額とした額に百分の八十を乗じて計算した金額を下回らない場合"])

    # 地方税法施行令 art. 15 — FixedAssetTaxBase5Percent.lean (5%算定)
    yield ("地方税法施行令 art. 15（固定資産税課税標準5%）↔ FixedAssetTaxBase5Percent.lean",
           "325CO0000000245", "file", None,
           ["課税標準となるべき価格に、百分の五を乗じて得た額"])

    # 租税特別措置法 art. 10の2 — SpecialRndDeduction20Percent.lean (20%算定)
    yield ("租税特別措置法 art. 10_2（特別試験研究費控除20%）↔ SpecialRndDeduction20Percent.lean",
           "332AC0000000026", "file", None,
           ["控除対象特別試験研究費の額のうち前二号に規定する政令で定める金額以外の金額の百分の二十に相当する金額"])

    # 租税特別措置法施行令 art. 51の2 — EnergyEfficiency110Pct.lean (110%)
    yield ("租税特別措置法施行令 art. 51_2（効率110%以上）↔ EnergyEfficiency110Pct.lean",
           "332CO0000000043", "file", None,
           ["エネルギー消費効率が平成二十七年度基準エネルギー消費効率に百分の百十を乗じて得た数値以上であること。"])

    # 租税特別措置法 art. 87 — SpecialMeasuresBracket50To80M.lean (5000万超8000万以下)
    yield ("租税特別措置法 art. 87（5000万超8000万以下）↔ SpecialMeasuresBracket50To80M.lean",
           "332AC0000000026", "file", None,
           ["五千万円を超え八千万円以下の金額"])

    # 租税特別措置法施行規則 art. 12 — SpecialMeasuresRate50.lean (50%)
    yield ("租税特別措置法施行規則 art. 12（割合50%）↔ SpecialMeasuresRate50.lean",
           "332M50000040015", "file", None,
           ["法第三十条第四項に規定する割合は、百分の五十とする。"])

    # 租税特別措置法施行規則 art. 19の5 — SpecialMeasuresRate90.lean (90%)
    yield ("租税特別措置法施行規則 art. 19_5（割合90%）↔ SpecialMeasuresRate90.lean",
           "332M50000040015", "file", None,
           ["法第四十一条の十二の二第六項第一号ニに規定する財務省令で定める割合は、百分の九十とする。"])

    # 租税特別措置法 art. 8の2 — PrivateFundRate20To15.lean (20%→15%)
    yield ("租税特別措置法 art. 8_2（私募公社債20→15%）↔ PrivateFundRate20To15.lean",
           "332AC0000000026", "file", None,
           ["これらの規定に規定する百分の二十の税率は、百分の十五の税率とする。"])

    # 相互主義非課税法施行令 art. 14 — ReciprocityRate85PerMille.lean (8.5%)
    yield ("相互主義非課税法施行令 art. 14（税率8.5%）↔ ReciprocityRate85PerMille.lean",
           "337CO0000000227", "file", None,
           ["法第十五条第十九項第二号に規定する政令で定める税率は、百分の八・五とする。"])

    # 所得税法施行規則 art. 90の2 — IncomeRegulationRate90.lean (90%)
    yield ("所得税法施行規則 art. 90_2（割合90%）↔ IncomeRegulationRate90.lean",
           "340M50000040011", "file", None,
           ["令第三百五十二条の二第二項第四号に規定する財務省令で定める割合は、百分の九十とする。"])

    # 租税特別措置法施行令 art. 39の17 — ForeignBankShareOver50.lean (50%超)
    yield ("租税特別措置法施行令 art. 39_17（持株50%超）↔ ForeignBankShareOver50.lean",
           "332CO0000000043", "file", None,
           ["発行済株式等の百分の五十を超える数又は金額の株式等を有するもの"])

    # 法人税法施行令 art. 155の32 — MemberRatiosAtMost5.lean (両割合5%以下)
    yield ("法人税法施行令 art. 155_32（両割合5%以下）↔ MemberRatiosAtMost5.lean",
           "340CO0000000097", "file", None,
           ["当該構成員に係る前号イ及びロに掲げる割合のいずれもが百分の五以下であること。"])

    # 租税特別措置法施行令 art. 33の3 — NetPremium50Percent.lean (50%算定)
    yield ("租税特別措置法施行令 art. 33_3（正味収入保険料50%）↔ NetPremium50Percent.lean",
           "332CO0000000043", "file", None,
           ["正味収入保険料の百分の五十に相当する金額"])

    # 法人税法施行令 art. 155の8 — CorporateAssetFivePercent.lean (5%算定)
    yield ("法人税法施行令 art. 155_8（資産額5%）↔ CorporateAssetFivePercent.lean",
           "340CO0000000097", "file", None,
           ["有形固定資産その他の資産の額として財務省令で定める金額の百分の五に相当する金額"])

    # 地方税法施行令 art. 15 — CityPlanningTaxBase5Percent.lean (都市計画税5%)
    yield ("地方税法施行令 art. 15（都市計画税課税標準5%）↔ CityPlanningTaxBase5Percent.lean",
           "325CO0000000245", "file", None,
           ["都市計画税の課税標準となるべき価格に、百分の五を乗じて得た額"])

    # 租税特別措置法施行令 art. 51の2 — EnergyEfficiency173Pct.lean (173%)
    yield ("租税特別措置法施行令 art. 51_2（効率173%以上）↔ EnergyEfficiency173Pct.lean",
           "332CO0000000043", "file", None,
           ["エネルギー消費効率が平成二十二年度基準エネルギー消費効率に百分の百七十三を乗じて得た数値以上であること。"])

    # 租税特別措置法 art. 42の14 — SpecialMeasures20PercentAmount.lean (20%相当額)
    yield ("租税特別措置法 art. 42_14（20%相当額）↔ SpecialMeasures20PercentAmount.lean",
           "332AC0000000026", "file", None,
           ["同条第一項又は第二項に規定する百分の二十に相当する金額"])

    # 地方税法施行令 art. 43の8 — LightOilNonHandlingPeriod1Y.lean (1年以上)
    yield ("地方税法施行令 art. 43_8（軽油取扱休止1年以上）↔ LightOilNonHandlingPeriod1Y.lean",
           "325CO0000000245", "file", None,
           ["一年以上引き続き軽油の製造、輸入又は販売をしていないこと。"])

    # 税理士法 art. 25 — TaxAccountantMissingPeriod2Y.lean (所在不明2年以上)
    yield ("税理士法 art. 25（所在不明2年以上）↔ TaxAccountantMissingPeriod2Y.lean",
           "326AC1000000237", "file", None,
           ["二年以上継続して所在が不明であるとき。"])

    # 相続税法 art. 23 — ResidualPeriod10To15.lean (10年超15年以下)
    yield ("相続税法 art. 23（残存期間10年超15年以下）↔ ResidualPeriod10To15.lean",
           "325AC0000000073", "file", None,
           ["残存期間が十年を超え十五年以下のもの"])

    # 酒税法 art. 12 — SakeNonBrewingPeriod3Y.lean (製造休止3年以上)
    yield ("酒税法 art. 12（酒類製造休止3年以上）↔ SakeNonBrewingPeriod3Y.lean",
           "328AC0000000006", "file", None,
           ["三年以上引き続き酒類を製造しない場合"])

    # 地方税法 art. 734 — OfficeFeeSpecialWardAmount.lean (175万/229万円)
    yield ("地方税法 art. 734（特別区内外による額）↔ OfficeFeeSpecialWardAmount.lean",
           "325AC0000000226", "file", None,
           ["百七十五万円（事務所等が特別区の区域外にも所在する場合以外の場合には、二百二十九万円）"])

    # 税関関係手数料令 art. 2 — CustomsPermissionFee21800.lean (21,800/21,700円)
    yield ("税関関係手数料令 art. 2（許可手数料21,800円）↔ CustomsPermissionFee21800.lean",
           "329CO0000000164", "file", None,
           ["二万千八百円（当該許可を受ける者が指定者である場合にあつては、二万千七百円）"])

    # 地方税法 art. 37 — DisabilityDeductionTiers.lean (障害者1万円/特別障害者10万円)
    yield ("地方税法 art. 37（障害者控除の二段階額）↔ DisabilityDeductionTiers.lean",
           "325AC0000000226", "file", None,
           ["当該障害者一人につき一万円", "当該特別障害者一人につき十万円"])

    # 租税特別措置法施行令 art. 11 — PerMilleSevenPointFive.lean (千分の七・五)
    yield ("租税特別措置法施行令 art. 11（千分の七・五読み替え）↔ PerMilleSevenPointFive.lean",
           "332CO0000000043", "file", None,
           ["同条第四項第三号中「百分の一」とあるのは、「千分の七・五」とする。"])

    # 地方税法 art. 15 — RealEstateAcquisitionAfterEnforcement.lean (施行日以後の不動産取得)
    yield ("地方税法 art. 15（施行日以後の不動産取得）↔ RealEstateAcquisitionAfterEnforcement.lean",
           "325AC0000000226", "file", None,
           ["新法第七十三条の二十七の二の規定は、施行日以後において不動産を取得した場合について適用する。"])

    # 相続税法 art. 18 — InheritanceDemandAfterEnforcement.lean (施行日以後の督促)
    yield ("相続税法 art. 18（施行日以後の督促）↔ InheritanceDemandAfterEnforcement.lean",
           "325AC0000000073", "file", None,
           ["新相続税法第三十四条第八項の規定は、施行日以後にする国税通則法第三十七条の規定による督促について適用する。"])

    # 地方税法 art. 37の2 — LocalTaxBracket1800To4000.lean (1800万超4000万以下)
    yield ("地方税法 art. 37_2（1800万超4000万以下）↔ LocalTaxBracket1800To4000.lean",
           "325AC0000000226", "file", None,
           ["千八百万円を超え四千万円以下の金額"])

    # 地方税法 art. 37の2 — LocalTaxBracketOver4000.lean (4000万超)
    yield ("地方税法 art. 37_2（4000万超）↔ LocalTaxBracketOver4000.lean",
           "325AC0000000226", "file", None,
           ["四千万円を超える金額"])

    yield ("地方道路税法 art. 15（十年/百万円の罰則上限）↔ LocalRoadTaxPenaltyBounds.lean",
           "330AC0000000104",
           "file", None,
           ["次の各号のいずれかに該当する者は、十年以下の拘禁刑若しくは百万円以下の罰金に処し、又はこれを併科する。"])

    yield ("customs tariff law art.7 dumping duty obligor - CustomsTariffArt7DumpingDutyObligor.lean",
           "143AC0000000054",
           "file", None,
           ["\u524d\u9805\u306e\u76f8\u6bba\u95a2\u7a0e\u306f\u3001\u5f53\u8a72\u76f8\u6bba\u95a2\u7a0e\u3092\u8ab2\u3055\u308c\u308b\u3053\u3068\u3068\u306a\u308b\u8ca8\u7269\u306e\u8f38\u5165\u8005\u304c\u7d0d\u3081\u308b\u7fa9\u52d9\u304c\u3042\u308b\u3082\u306e\u3068\u3059\u308b\u3002"])

    yield ("customs tariff law art.3_2 zero-rate and exempt goods - CustomsTariffArt3_2ZeroRateAndExemptGoods.lean",
           "143AC0000000054",
           "file", None,
           ["\u3053\u306e\u6cd5\u5f8b\u305d\u306e\u4ed6\u95a2\u7a0e\u306b\u95a2\u3059\u308b\u6cd5\u5f8b\u306e\u898f\u5b9a\u306b\u3088\u308a\u95a2\u7a0e\u306e\u7387\u304c\u7121\u7a0e\u3068\u3055\u308c\u3066\u3044\u308b\u8ca8\u7269\u53ca\u3073\u95a2\u7a0e\u304c\u514d\u9664\u3055\u308c\u308b\u8ca8\u7269"])

    yield ("customs tariff law art.9 extended period reading - CustomsTariffArt9ExtendedPeriodReading.lean",
           "143AC0000000054",
           "file", None,
           ["\u7b2c\u516d\u9805\u53ca\u3073\u7b2c\u4e03\u9805\u306e\u898f\u5b9a\u306f\u3001\u7b2c\u4e00\u9805\u306e\u898f\u5b9a\u306b\u3088\u308a\u6307\u5b9a\u3055\u308c\u305f\u671f\u9593\u3092\u524d\u9805\u306e\u898f\u5b9a\u306b\u3088\u308a\u5ef6\u9577\u3059\u308b\u5834\u5408\u306b\u3064\u3044\u3066\u6e96\u7528\u3059\u308b\u3002"])

    # 国税通則法施行令 art.25(1)(4) — FirstDemandNoticeDate.lean
    yield ("国税通則法施行令 25(1)(4)（二回以上→最初の発行日）↔ FirstDemandNoticeDate.lean",
           "337CO0000000135", "article", "第二十五条",
           ['当該告知書を二回以上にわたつて発した場合には、その最初に発した日'])

    # CustomsTariffArt15TreatyGoodsDelegation.lean - NORM|e88e79c1... (関税定率法 art.15(1) item10 DELEGATION, law 143AC0000000054)
    # Whole-law locator; needle is unique in the pinned act.
    yield ("customs tariff law art.15 treaty goods delegation - CustomsTariffArt15TreatyGoodsDelegation.lean",
           "143AC0000000054",
           "file", None,
           ["\u6761\u7d04\u306e\u898f\u5b9a\u306b\u3088\u308a\u8f38\u5165\u306e\u5f8c\u7279\u5b9a\u306e\u7528\u9014\u306b\u4f9b\u3055\u308c\u308b\u3053\u3068\u3092\u6761\u4ef6\u3068\u3057\u3066\u95a2\u7a0e\u3092\u514d\u9664\u3059\u308b\u3053\u3068\u3068\u3055\u308c\u3066\u3044\u308b\u8ca8\u7269\u3067\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3082\u306e"])

    # 航空機燃料譲与税法施行規則 art.1(2) — AviationFuelGrantHalfFloor.lean
    yield ("航空機燃料譲与税法施行規則 1(2)（二分の一の下限）↔ AviationFuelGrantHalfFloor.lean",
           "347M50000008026", "article", "第一条",
           ['空港を設置している市町村に係る前項の規定により按分した重量が当該空港において国内航空に従事する航空機に係る延べ重量の二分の一の重量に満たないときは、同項の規定にかかわらず、当該延べ重量の二分の一の重量を当該空港を設置している市町村に係る按分延べ重量とする。'])

    # InheritanceTaxArt59SupplementaryReading — 相続税法 附則59(5) 読替え
    # Norm unit NORM|04b6d44ade06008d19d4905278267d4f840442fb0ec58c7d670137fd3aa14ac7
    # Needle sits in an 附則 (SupplProvision) article; find_article_text sees main only,
    # so use the file-kind locator. Verified verbatim-unique in the pinned law snapshot.
    yield ("\u76f8\u7d9a\u7a0e\u6cd5 \u9644\u5247\u7b2c\u4e94\u5341\u4e5d\u6761\u7b2c\u4e94\u9805\u7b2c\u4e8c\u6587\uff08\u7d0d\u671f\u9650\u30fb\u91d1\u984d\u30fb\u5229\u5b50\u7a0e\u306e\u8aad\u66ff\u3048\uff09\u2194 InheritanceTaxArt59SupplementaryReading.lean (verbatim-unique needle in pinned \u9644\u5247 article; file-kind locator because find_article_text sees main provision only)",
           "325AC0000000073", "file", "59",
           ["\u3053\u306e\u5834\u5408\u306b\u304a\u3044\u3066\u3001\u540c\u9805\u7b2c\u4e00\u53f7\u4e2d\u300c\u306e\u7d0d\u671f\u9650\u307e\u3067\u306e\u671f\u9593\u306e\u6708\u6570\u300d\u3068\u3042\u308b\u306e\u306f\u300c\u306e\u7d0d\u671f\u9650\u307e\u3067\u306e\u671f\u9593\u300d\u3068\u3001\u300c\u91d1\u984d\uff08\u5f53\u8a72\u7d0d\u671f\u9650\u524d\u306b\u7d0d\u4ed8\u304c\u3042\u3064\u305f\u5834\u5408\u306b\u306f\u3001\u5f53\u8a72\u7b97\u51fa\u3057\u305f\u91d1\u984d\u304b\u3089\u3001\u5f53\u8a72\u7d0d\u671f\u9650\u524d\u306b\u7d0d\u4ed8\u3055\u308c\u305f\u7a0e\u984d\u3092\u57fa\u790e\u3068\u3057\u3001\u305d\u306e\u7d0d\u4ed8\u306e\u65e5\u306e\u7fcc\u65e5\u304b\u3089\u5f53\u8a72\u7d0d\u671f\u9650\u307e\u3067\u306e\u671f\u9593\u306e\u6708\u6570\u306b\u5fdc\u3058\u3001\u5229\u5b50\u7a0e\u306e\u5272\u5408\u3092\u4e57\u3058\u3066\u7b97\u51fa\u3057\u305f\u91d1\u984d\uff08\u5f53\u8a72\u7a0e\u984d\u304c\u4e8c\u56de\u4ee5\u4e0a\u306b\u5206\u5272\u3057\u3066\u7d0d\u4ed8\u3055\u308c\u305f\u5834\u5408\u306b\u306f\u3001\u5f53\u8a72\u91d1\u984d\u306e\u5408\u8a08\u984d\uff09\u3092\u63a7\u9664\u3057\u305f\u91d1\u984d\uff09\u300d\u3068\u3042\u308b\u306e\u306f\u300c\u91d1\u984d\u300d\u3068\u3001\u540c\u9805\u7b2c\u4e8c\u53f7\u4e2d\u300c\u306e\u6708\u6570\u306b\u5fdc\u3058\u3001\u5229\u5b50\u7a0e\u306e\u5272\u5408\u3092\u4e57\u3058\u3066\u7b97\u51fa\u3057\u305f\u91d1\u984d\uff08\u5f53\u8a72\u7d0d\u671f\u9650\u524d\u306b\u7d0d\u4ed8\u304c\u3042\u3064\u305f\u5834\u5408\u306b\u306f\u3001\u5f53\u8a72\u7b97\u51fa\u3057\u305f\u91d1\u984d\u304b\u3089\u3001\u5f53\u8a72\u7d0d\u671f\u9650\u524d\u306b\u7d0d\u4ed8\u3055\u308c\u305f\u7a0e\u984d\u3092\u57fa\u790e\u3068\u3057\u3001\u305d\u306e\u7d0d\u4ed8\u306e\u65e5\u53c8\u306f\u524d\u56de\u306e\u5206\u7d0d\u7a0e\u984d\u306e\u7d0d\u671f\u9650\u306e\u3044\u305a\u308c\u304b\u9045\u3044\u65e5\u306e\u7fcc\u65e5\u304b\u3089\u305d\u306e\u56de\u306e\u5206\u7d0d\u7a0e\u984d\u306e\u7d0d\u671f\u9650\u307e\u3067\u306e\u671f\u9593\u306e\u6708\u6570\u306b\u5fdc\u3058\u3001\u5229\u5b50\u7a0e\u306e\u5272\u5408\u3092\u4e57\u3058\u3066\u7b97\u51fa\u3057\u305f\u91d1\u984d\uff08\u5f53\u8a72\u7a0e\u984d\u304c\u4e8c\u56de\u4ee5\u4e0a\u306b\u5206\u5272\u3057\u3066\u7d0d\u4ed8\u3055\u308c\u305f\u5834\u5408\u306b\u306f\u3001\u5f53\u8a72\u91d1\u984d\u306e\u5408\u8a08\u984d\uff09\u3092\u63a7\u9664\u3057\u305f\u91d1\u984d\uff09\u300d\u3068\u3042\u308b\u306e\u306f\u300c\u306b\u5fdc\u3058\u3001\u5229\u5b50\u7a0e\u306e\u5272\u5408\u3092\u4e57\u3058\u3066\u7b97\u51fa\u3057\u305f\u91d1\u984d\u300d\u3068\u3059\u308b\u3002"])

    # LocalTaxArt72_49_12IndividualBusinessIncomeDelegation.lean - LocalTaxArt72_49_12IndividualBusinessIncomeDelegation (地方税法 DELEGATION, law 325AC0000000226)
    yield ("local tax law art.72-49-12(16) individual business income calculation delegation - LocalTaxArt72_49_12IndividualBusinessIncomeDelegation.lean", "325AC0000000226", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u500b\u4eba\u306e\u4e8b\u696d\u306e\u6240\u5f97\u306e\u7b97\u5b9a\u306b\u3064\u3044\u3066\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # LocalTaxArt72_80_2CorporateTrustApplicationDelegation.lean - LocalTaxArt72_80_2CorporateTrustApplicationDelegation (地方税法 DELEGATION, law 325AC0000000226)
    yield ("local tax law art.72-80-2(6) corporate-trust application delegation - LocalTaxArt72_80_2CorporateTrustApplicationDelegation.lean", "325AC0000000226", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u6cd5\u4eba\u8ab2\u7a0e\u4fe1\u8a17\u7b49\u306e\u53d7\u8a17\u8005\u306b\u3064\u3044\u3066\u306e\u3053\u306e\u7bc0\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # SugarContentFloor40 — sugar
    yield ("SugarContentFloor40 ↔ SugarContentFloor40.lean", "344M50000040016", "article", "第十条", ["全重量の百分の四十以上のしよ糖"])

    # ExamScoreThreshold45 — 沖縄復帰特別措置省令 art.15（試験成績45%下限）
    yield ("沖縄復帰特別措置省令 art.15（試験成績45%下限） ↔ ExamScoreThreshold45.lean", "347M50000040044", "article", "第十五条", ["総点数の百分の四十五以上"])

    # AuctionDepositFloor10 — 国税徴収法 art.100（公売保証金＝見積価額の10%以上）
    yield ("国税徴収法 art.100（公売保証金＝見積価額の10%以上） ↔ AuctionDepositFloor10.lean", "334AC0000000147", "article", "第百条", ["見積価額の百分の十以上の額"])

    # 防衛特別法人税省令 art.5(2)(1) — DefenseCorpPublicCapital100M.lean
    yield ("防衛特別法人税省令 5(2)(1)（設立時資本一億円超）↔ DefenseCorpPublicCapital100M.lean",
           "507M60000040031", "article", "第五条",
           ['その設立の時における資本金の額又は出資金の額が一億円を超える法人（公益法人等（法人税法第二条第六号に規定する公益法人等をいう。次号及び第三号において同じ。）を除く。）'])

    # 相続税法 art.21の7 表 — InheritanceTaxArt21_7Bracket4M6M.lean
    yield ("相続税法 art.21の7 表（四百万円を超え六百万円以下の金額）↔ InheritanceTaxArt21_7Bracket4M6M.lean",
           "325AC0000000073", "table_cell", "第二十一条の七",
           ["四百万円を超え六百万円以下の金額", "第二十一条の七"])

    # CustomsTariffArt7InvestigationStartDeadline.lean — NORM|30ed71fa... (art.7(7))
    # Distinct from art.7(31): deadline runs from the investigation start.
    yield ("customs tariff art.7 investigation start deadline - CustomsTariffArt7InvestigationStartDeadline.lean",
           "143AC0000000054",
           "article", "第七条",
           ["前項の調査は、当該調査を開始した日から一年以内に終了するものとする。"])

    # PetroleumCoalTaxArt10_2ApplicationMattersDelegation.lean - PetroleumCoalTaxArt10_2ApplicationMattersDelegation (石油石炭税法 DELEGATION, law 353AC0000000025)
    yield ("petroleum and coal tax law art.10-2(6) application matters delegation - PetroleumCoalTaxArt10_2ApplicationMattersDelegation.lean", "353AC0000000025", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u7b2c\u4e00\u9805\u53c8\u306f\u7b2c\u4e8c\u9805\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # PetroleumCoalTaxArt15ApplicationMattersDelegation.lean - PetroleumCoalTaxArt15ApplicationMattersDelegation (石油石炭税法 DELEGATION, law 353AC0000000025)
    yield ("petroleum and coal tax law art.15(6) application matters delegation - PetroleumCoalTaxArt15ApplicationMattersDelegation.lean", "353AC0000000025", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u3053\u308c\u3089\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # HighPolyethyleneTerephthalateAntidumpingSeparateTariff.lean
    # NORM|002a3c8c... art.4(1): separate duties + appended table / treaty rate.
    yield ("高重合度ポリエチレンテレフタレート不当廉売関税政令 art.4 - HighPolyethyleneTerephthalateAntidumpingSeparateTariff.lean",
           "429CO0000000234",
           "article", "第四条",
           ["特定貨物又は暫定不当廉売関税賦課貨物に課する不当廉売関税及び法の別表の税率（条約中に関税について特別の規定があり当該特別の規定の適用がある場合にあっては、当該特別の規定による税率とする。）による関税については、それぞれ別個の関税として関税法（昭和二十九年法律第六十一号）第二章の規定を適用する。"])

    # AlcoholTaxArt28_2ApplicationMattersDelegation.lean - AlcoholTaxArt28_2ApplicationMattersDelegation (酒税法 DELEGATION, law 328AC0000000006)
    yield ("alcohol tax law art.28-2(6) application matters delegation - AlcoholTaxArt28_2ApplicationMattersDelegation.lean", "328AC0000000006", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u7b2c\u4e00\u9805\u53c8\u306f\u7b2c\u4e8c\u9805\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # AlcoholTaxArt39ApplicationMattersDelegation.lean - AlcoholTaxArt39ApplicationMattersDelegation (酒税法 DELEGATION, law 328AC0000000006)
    yield ("alcohol tax law art.39(26) application matters delegation - AlcoholTaxArt39ApplicationMattersDelegation.lean", "328AC0000000006", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u3053\u308c\u3089\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # TobaccoTaxArt12_2ApplicationMattersDelegation.lean - TobaccoTaxArt12_2ApplicationMattersDelegation (たばこ税法 DELEGATION, law 359AC0000000072)
    yield ("tobacco tax law art.12-2(6) application matters delegation - TobaccoTaxArt12_2ApplicationMattersDelegation.lean", "359AC0000000072", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u7b2c\u4e00\u9805\u53c8\u306f\u7b2c\u4e8c\u9805\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # TobaccoTaxArt47ConversionMattersDelegation.lean - TobaccoTaxArt47ConversionMattersDelegation (たばこ税法 DELEGATION, law 359AC0000000072)
    yield ("tobacco tax law art.47(5) manufactured-tobacco count conversion matters delegation - TobaccoTaxArt47ConversionMattersDelegation.lean", "359AC0000000072", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u3053\u308c\u3089\u306e\u898f\u5b9a\u306b\u898f\u5b9a\u3059\u308b\u88fd\u9020\u305f\u3070\u3053\u306e\u672c\u6570\u306e\u63db\u7b97\u65b9\u6cd5\u306b\u3064\u3044\u3066\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # NationalTaxAppealsBranchDeputyAppointmentDelegation.lean — NORM|35a131... art.2
    yield ("国税不服審判所組織令 art.2 - NationalTaxAppealsBranchDeputyAppointmentDelegation.lean",
           "345CO0000000050",
           "article", "第二条",
           ["国税不服審判所の支部（以下「支部」という。）のうち財務省令で定めるものに、次席国税審判官各一人を置き、国税審判官をもつてこれに充てる。"])

    # NationalTaxAppealsBranchDirectory.lean — NORM|a11280c... art.1 appended table.
    yield ("国税不服審判所組織規則 art.1 - NationalTaxAppealsBranchDirectory.lean",
           "345M50000040017",
           "article", "第一条",
           ["国税不服審判所の支部（以下「支部」という。）の名称、位置及び管轄区域は、別表のとおりとする。"])

    # GasolineTaxArt14_2ApplicationMattersDelegation.lean - GasolineTaxArt14_2ApplicationMattersDelegation (揮発油税法 DELEGATION, law 332AC0000000055)
    yield ("gasoline tax law art.14-2(6) application matters delegation - GasolineTaxArt14_2ApplicationMattersDelegation.lean", "332AC0000000055", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u7b2c\u4e00\u9805\u53c8\u306f\u7b2c\u4e8c\u9805\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # CustomsTemporaryMeasureArt7_7ApplicationMattersDelegation.lean - CustomsTemporaryMeasureArt7_7ApplicationMattersDelegation (関税暫定措置法 DELEGATION, law 335AC0000000036)
    yield ("customs temporary measures law art.7-7(11) application matters delegation - CustomsTemporaryMeasureArt7_7ApplicationMattersDelegation.lean", "335AC0000000036", "file", None, ["\u524d\u5404\u9805\u306b\u5b9a\u3081\u308b\u3082\u306e\u306e\u307b\u304b\u3001\u3053\u308c\u3089\u306e\u898f\u5b9a\u306e\u9069\u7528\u306b\u95a2\u3057\u5fc5\u8981\u306a\u4e8b\u9805\u306f\u3001\u653f\u4ee4\u3067\u5b9a\u3081\u308b\u3002"])

    # ConsumptionTaxReformFairTransfer — exact art.7(1)(一)ホ queue unit
    yield ("ConsumptionTaxReformFairTransfer exact queue unit ↔ ConsumptionTaxReformFairTransfer.lean",
           "424AC0000000068",
           "article", "第七条",
           ["消費税率が段階的に引き上げられることも踏まえ、消費税（地方消費税を含む。以下ホからトまで及びヌにおいて同じ。）の円滑かつ適正な転嫁に支障が生ずることのないよう、事業者の実態を十分に把握し、次に定める取組を含め、より徹底した対策を講ずる。"])

def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8")
    NOT_YET_COVERED = [
        "LocalIncomeTax.lean art. 34 のその他の控除（生命保険料控除・地震保険料控除の参照先／art. 34(1)関連の剰余と差額ベースで補填控除の計算）の literal のうち未検査のもの（医療費控除・障害者控除・寡婦控除・ひとり親控除・配偶者控除・基礎控除・特定親族特別控除は covered）",
        "LocalExemption.lean / LocalPrivilege.lean / LocalObligor.lean（賦課方式の税額算定 literal なし／定義分類器）",
        "KanzeiGoods.lean（関税法 art. 2 の物品定義分類器・税率 literal なし／cross_law の pin のみ）",
        "RegistrationTax.lean の未採用帯域（仮登記・分離の登記等）の literal のうち未検査のもの",
        "RegistrationQualificationFees.lean の未採用帯域（第三十二号（五十六）以降： 免許登録型登記 数百点 の登録）／百六十以降： 国家行政書士等の専門資格の登録等）",
        "ConsumptionTaxRate.lean の次のアンカー外（art. 29(2)／art. 28 課税標準・art. 30 仕入税額控除 等）— モデル未採用かつ未検査",
        "InheritanceSurcharge.lean art. 17 の相続税額算出（相続税法 art. 17 には literal がない・割合計算のみ。InheritanceApportionment.lean としてモデル化済み・literal 監査対象外）",
        "LowAlcoholDutySpecialRate.lean の射程外（酒税法 art. 23 の一般税率そのもの／art. 87 の承認酒類製造者の特例／art. 87の3以降／発泡性の判定／蒸留酒類ホの除外の条文内定義 — 低アルコール特例の税額式のみモデル化）",
        "ListedDividendWithholding.lean の art. 9の3の二(1) 第一号〜六号 のカテゴリ定義・基准日の政令規定／第三項各号の暫定外国税按分計算（art. 9の3 の 15% 読み替えパスと合わせて非モデル化・caller-established）",
        "StampDuty.art. 20 の非常に深い集計（構成要素の合算順そのもの・§20(2) と §20(7) の附帯税の係数の遡及計算・他法令の基礎算定との相互作用等）は未検査（§20(2)(5) の interaction はモデル化済み）",
        "CounterexampleSweep-covered impls (already subject to L6, not pinned-literal audit)",
        "all L3 actor/definition modules (no rate/amount literals to transcribe)",
    ]

    failures = []
    passed = 0
    total = 0
    for name, law_id, kind, title, needles in checks():
        total += 1
        if kind == "article":
            haystack = find_article_text(law_id, title)
            if haystack is None:
                failures.append(f"{name}: article {title} NOT FOUND in pinned law {law_id}")
                continue
        else:
            haystack = load_law_text(law_id)
        missing = [n for n in needles if not contains(haystack, n)]
        if missing:
            failures.append(f"{name}: missing {len(missing)}/{len(needles)} anchor(s): {missing}")
        else:
            passed += 1
            print(f"PASS  {name}")
    print()
    print(f"transcription audit: {passed}/{total} checks passed")
    print("(transcription fidelity only — NOT a semantics audit, NOT legal correctness)")
    print()
    print("NOT YET COVERED by this audit (transcription unverified, treat accordingly):")
    for name in NOT_YET_COVERED:
        print(f"  - {name}")
    if failures:
        print()
        for f in failures:
            print("FAIL", f)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
