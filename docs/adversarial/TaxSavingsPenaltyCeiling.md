### TaxSavingsPenaltyCeiling.lean — 納税貯蓄組合法第14条第1項

- 一次資料（pinned）: `data/raw/326AC1000000145_20211122_503AC0000000046.law.json`; law id `326AC1000000145`; revision `326AC1000000145_20211122_503AC0000000046`; SHA-256 `FC6C4CA152291C10C1218A62303A879195BFBBE95A056D0E264EE0315BBC4E2B`.
- 独立再抽出: raw JSON の MainProvision の Article `Num=14`、Paragraph `Num=1` を走査し、「次の各号のいずれかに該当する者は、十万円以下の過料に処する。」を取得。段落内の正規化後出現回数は1。
- 照合 / 判定: 「十万円」を10×10,000=100,000円と読み、独立仕様 `specPenaltyCeilingYen=100_000` と実装の上限を照合。独立仕様は実装定数を参照せず、全額について切り捨て差額式と上限式をkernel proofで結ぶ。人が liability 各号を認定したものではない。

### H / T / D / C / U（H/T/D/C/U 記録）

- **H（反証可能仮説）**: 「十万円以下」は包含的上限 `≤ 100_000` を表す。
- **T（再現検査）**: pin のlaw id・revision・条・normative idを検査し、Article 14 / Paragraph 1 と正確な原文が一意であることを独立source auditで照合。Leanの独立spec literalと境界examplesもCIで確認する。
- **D（判定）**: current-enforced raw snapshot で条・段落・needleが一意ならPASS。exact CI runのmodule hash attestationを別途照合する。
- **C（対立解釈）**: 上限を `≤` でなく `<` と読むと100,000円が異なる。原文の「以下」を包含的に扱う。
- **U（未確定）**: 各号に該当する者、賦課手続、他段落・政令は範囲外。法的妥当性の人手審査は `LEGAL_REVIEW_PENDING`。
