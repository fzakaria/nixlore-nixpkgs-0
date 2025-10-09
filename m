From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdePackages: Gear 25.08.1 -> 25.08.2
Date: Thu, 09 Oct 2025 20:46:16 +0000
Message-ID: <450440.patch.5a074409d61f@nixpkgs.nixlore.dev>
In-Reply-To: <450440@nixpkgs.nixlore.dev>
References: <450440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450440/commits/5a074409d61f20242a13fd76b5c338832628cd2a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/gear.json | 1494 +++++++++++++-------------
 1 file changed, 747 insertions(+), 747 deletions(-)

diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index af63ba7d9c4f..7c8a66002ab9 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1247 +1,1247 @@
 {
   "accessibility-inspector": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/accessibility-inspector-25.08.1.tar.xz",
-    "hash": "sha256-uxrdoVonmK3BpIaCprcj3V9pEcnhZat/qZUr7oTqPnE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/accessibility-inspector-25.08.2.tar.xz",
+    "hash": "sha256-Z8RYiX+GK+aoQ0zI5x5By5974VtHT0t7a0TwC6+2UmE="
   },
   "akonadi": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-25.08.1.tar.xz",
-    "hash": "sha256-0yrVQ1u3ydoGoAz+8IBPjXd4T/z4UhuVEAXBA1Vyr94="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadi-25.08.2.tar.xz",
+    "hash": "sha256-Qc/q3+h7Ao1yAGjAReuebLId+p7bJHpUiNmz/GExww4="
   },
   "akonadi-calendar": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-calendar-25.08.1.tar.xz",
-    "hash": "sha256-N75Kb02zcqXBrHwthyF7aM0yItYiiYOJcox85pi0iFw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadi-calendar-25.08.2.tar.xz",
+    "hash": "sha256-wnrtySzylXBjazodxARKvuKaajbTU23usy1VjXmzVGE="
   },
   "akonadi-calendar-tools": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-calendar-tools-25.08.1.tar.xz",
-    "hash": "sha256-WKQLSMjDaqX0pfW9//VvLtGU/Mk1TaXgkStgC60qkgw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadi-calendar-tools-25.08.2.tar.xz",
+    "hash": "sha256-nIS+nz+VDOV1oyjUrKia/3v8f5CijPRCNqgzUoTmOog="
   },
   "akonadi-contacts": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-contacts-25.08.1.tar.xz",
-    "hash": "sha256-iTpfU/j96/3uXBmy/D/EVEFlTKmObF5hBXrersq7Pxs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadi-contacts-25.08.2.tar.xz",
+    "hash": "sha256-ZQwDTN8qq15TqL5XnK1nep2PzDXttwTncgLpBbD44gI="
   },
   "akonadi-import-wizard": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-import-wizard-25.08.1.tar.xz",
-    "hash": "sha256-PwMJ7Dtkk4fGzxlHXpirBrUsyqLKnA2V/lpr/OkwJxI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadi-import-wizard-25.08.2.tar.xz",
+    "hash": "sha256-ORQ1Jp8sBhoJ6KcnpbpuOdPFkItpF6EYRthEbkmgO9U="
   },
   "akonadi-mime": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-mime-25.08.1.tar.xz",
-    "hash": "sha256-VtCpS7pq9d250hlXKtPWvwoDU6e4ju6P4rj9q5EpN2w="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadi-mime-25.08.2.tar.xz",
+    "hash": "sha256-AAdRMbRrwa/L6qP86IUvdr7W8FMVeY6GEY4PyuDE3ks="
   },
   "akonadi-search": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadi-search-25.08.1.tar.xz",
-    "hash": "sha256-x/XWueALhyAKrvhwQq/TOV1Fj4CFfMXrHB/vQbT7vLk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadi-search-25.08.2.tar.xz",
+    "hash": "sha256-K+VinvzH8BNP22Gp+QYrxZsAq1XoG478dq8Yy11mpYg="
   },
   "akonadiconsole": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akonadiconsole-25.08.1.tar.xz",
-    "hash": "sha256-ZkkkDORrJaTeVQUlSLuEUp1/8r+o3lc47fBorC2RKtM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akonadiconsole-25.08.2.tar.xz",
+    "hash": "sha256-OFPxGuQUZSF2SolzPnCJxmfpyntD/ckTsmTKWTdVIpE="
   },
   "akregator": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/akregator-25.08.1.tar.xz",
-    "hash": "sha256-uzqVcIj3mUNZVEsID33bTu0YhEx6A/az/ZKPXIO/fO0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/akregator-25.08.2.tar.xz",
+    "hash": "sha256-0KZvccUVnLv+N+B2LRVXBRVpL4ZG+1WhkYDW1Sms/O4="
   },
   "alligator": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/alligator-25.08.1.tar.xz",
-    "hash": "sha256-cBPCBhwDGzYNccwKaSZ53jPciAQCecQoypdjmUDYqmc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/alligator-25.08.2.tar.xz",
+    "hash": "sha256-QIZjRzpKuUJWnSeo1SfkroUrK8vDyhpHQcY+HX64P2Y="
   },
   "analitza": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/analitza-25.08.1.tar.xz",
-    "hash": "sha256-YDvzsSZpLeAXqVp4G4au+RUS2dtRTs3UpeevdbfgDRQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/analitza-25.08.2.tar.xz",
+    "hash": "sha256-124Mohk8mQPyBUYStMz2tPPU4VxeV37/M+9UV/arcGk="
   },
   "angelfish": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/angelfish-25.08.1.tar.xz",
-    "hash": "sha256-vJGUMNluBC8acYHgdME1dtBAZeXACgs4iIEkSRydF3Q="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/angelfish-25.08.2.tar.xz",
+    "hash": "sha256-NWH87SN49oIUteK8qAEXpgosCPpdUiOoHwzIN4mr28Q="
   },
   "arianna": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/arianna-25.08.1.tar.xz",
-    "hash": "sha256-GBzu6OPR5QUIYt/cn+kVUu43yinuv9YAs0sBWqRCQYM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/arianna-25.08.2.tar.xz",
+    "hash": "sha256-DsL4hIjZhP+cy7pDEfffP7SI+L3HRIAJwctGrSbAdCg="
   },
   "ark": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ark-25.08.1.tar.xz",
-    "hash": "sha256-L+u6sRiB49MvRMQQcEHVOx1TU8jJXE1lNqtX3glY+W8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ark-25.08.2.tar.xz",
+    "hash": "sha256-dj6r7B6ABQ80Q7t6C8Ntd3soqwcgDvsWYwvzP32wy8o="
   },
   "artikulate": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/artikulate-25.08.1.tar.xz",
-    "hash": "sha256-uVv16OSMus3KcruCXKdL5Z0LTN2UEyk7dFU0hdnLboI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/artikulate-25.08.2.tar.xz",
+    "hash": "sha256-y6ybg9tGEp5egY+CYTdRcyxuMuenWWd8S5F8cWSgX1M="
   },
   "audex": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/audex-25.08.1.tar.xz",
-    "hash": "sha256-n3PthFbtTto4e5cxxwRfInzVFlPDDq+lmkRkQwCUiSM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/audex-25.08.2.tar.xz",
+    "hash": "sha256-n4N+u12L0E8Jr5uyKIGfWl/ismllto5tcm5vJDJvPGM="
   },
   "audiocd-kio": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/audiocd-kio-25.08.1.tar.xz",
-    "hash": "sha256-ZyvB3/9NIocF1Jml/YGNi9tZRudPYjqc4fItRgrswHA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/audiocd-kio-25.08.2.tar.xz",
+    "hash": "sha256-rnWN3W+r6i2Af0qLcbmLGtLwtTCu6+O1eUtRhxYvkL8="
   },
   "audiotube": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/audiotube-25.08.1.tar.xz",
-    "hash": "sha256-5I2xVJkJIu1w3HOyxNfKUZd2iWwTzjy2/RF9sy/l4tw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/audiotube-25.08.2.tar.xz",
+    "hash": "sha256-PmPdKaJwsP95Xk9QeoMlYa5XKinYomjVubBV4B4PSlA="
   },
   "baloo-widgets": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/baloo-widgets-25.08.1.tar.xz",
-    "hash": "sha256-hk12VG2tIc77aPdhUE3Im7/isk/EA+01ifpgm6h2VfE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/baloo-widgets-25.08.2.tar.xz",
+    "hash": "sha256-XGzTy29NC2ifxCNnxUGKxr8XiXhxQ5T/tbzV86c0G80="
   },
   "blinken": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/blinken-25.08.1.tar.xz",
-    "hash": "sha256-35JouKPBnlccSaFtKg35r4NEZ4YUYdM4lPCnd1M+bEs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/blinken-25.08.2.tar.xz",
+    "hash": "sha256-AsermlIShX8/KOoR4BPs7kf6vYbQ3o9yCi8HTqNzq8w="
   },
   "bomber": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/bomber-25.08.1.tar.xz",
-    "hash": "sha256-wDwQMFD3Wums3U5WuVgP01xxtxTJptkBJNfrOTjFy+w="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/bomber-25.08.2.tar.xz",
+    "hash": "sha256-VOdFXk4nte9CtcFL1H0jmvZGP7z6eTrp7VlWT6xqibY="
   },
   "bovo": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/bovo-25.08.1.tar.xz",
-    "hash": "sha256-vxHs/291SkggQs5fIHHCN/OikvYv0gDO689hQfQ+Zt0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/bovo-25.08.2.tar.xz",
+    "hash": "sha256-dOqMcZHDqZtkkOxQmMqzrVFrxE7h59673zfK4a7t2/s="
   },
   "calendarsupport": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/calendarsupport-25.08.1.tar.xz",
-    "hash": "sha256-IvggbvqT4CAQEki239ZKCCurPzpcSMm1CjAUc/kf5Ec="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/calendarsupport-25.08.2.tar.xz",
+    "hash": "sha256-Lzw9pv9gDFccli4YyrfSpseA154oK5TextcKbwhNbUY="
   },
   "calindori": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/calindori-25.08.1.tar.xz",
-    "hash": "sha256-rsMe8O5BCaBFru8aI0qNmbQ/PB1/cJQCn/L2CaPat94="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/calindori-25.08.2.tar.xz",
+    "hash": "sha256-9eH0pexsT220s+BRUgNKetlffanC4IvCsnrMjMI+aok="
   },
   "calligra": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/calligra-25.08.1.tar.xz",
-    "hash": "sha256-M2RIGI/C/4ie/CEEkYO0aJ5VB9WH0+i9LCWCwvnP6N8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/calligra-25.08.2.tar.xz",
+    "hash": "sha256-319aPsI+evmPOAW0vYQmlH4AyNdeP0QU1dpYDgdwCUg="
   },
   "cantor": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/cantor-25.08.1.tar.xz",
-    "hash": "sha256-HpKqbKYb4GU4jRDw28mgk5OJMZCguufJjN/YY89K25Q="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/cantor-25.08.2.tar.xz",
+    "hash": "sha256-JZxEFr/CtgzpSZodoP70jVNpsLY+/nW8sNDIkGovIAA="
   },
   "colord-kde": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/colord-kde-25.08.1.tar.xz",
-    "hash": "sha256-pC53qPrwzFhStLaf4nwWqeaqEK1e1DaYK99+FECeuKM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/colord-kde-25.08.2.tar.xz",
+    "hash": "sha256-Sks0OGQoIidW6TM+EobQA6+syy/szKkmhffRQruatgk="
   },
   "dolphin": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/dolphin-25.08.1.tar.xz",
-    "hash": "sha256-CLBRwGlnJP2NYg/6avwb/wgFkqNWt5ziu1C8hBBx6s0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/dolphin-25.08.2.tar.xz",
+    "hash": "sha256-BvTxaY9kB/00uMmyED2RohzKtkZ0hbtfoj4jc26mZ5E="
   },
   "dolphin-plugins": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/dolphin-plugins-25.08.1.tar.xz",
-    "hash": "sha256-d/Qi1f2F31QHB8/arwQgg4QaK4+ni6dP/68n9tMcGcs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/dolphin-plugins-25.08.2.tar.xz",
+    "hash": "sha256-QxHdWblKASYl5/tlh9Tw7AENslccsrUIevAZCc8VD8g="
   },
   "dragon": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/dragon-25.08.1.tar.xz",
-    "hash": "sha256-v28+GY0el2jOq8d9zMEw8qa0MmDsI/KWT5Sr3F1fdx8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/dragon-25.08.2.tar.xz",
+    "hash": "sha256-AUNDWenG/kqX8fkgPlF7OCqpI3RrR85rJSs23wuBiug="
   },
   "elisa": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/elisa-25.08.1.tar.xz",
-    "hash": "sha256-a7oe3Qy4c0PpU5DPKWd+9Y14hkio9hArZD8UHF1/JOg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/elisa-25.08.2.tar.xz",
+    "hash": "sha256-4HUIsISk9d8bzqdYynBailPJDcAfb1Q1qe84eF0bEcE="
   },
   "eventviews": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/eventviews-25.08.1.tar.xz",
-    "hash": "sha256-XGvGqHRlUQWUfXdgBU5ZtX2k53eS0/1SDO0ct1lrnQE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/eventviews-25.08.2.tar.xz",
+    "hash": "sha256-bcE4iCT+WrVtG+FbOX6IhKvo4dujel19PGsXQ8TXYjU="
   },
   "falkon": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/falkon-25.08.1.tar.xz",
-    "hash": "sha256-/Tg68H/1KjCxudqJoB2auenxr6X8JWdSa6IxQyrniYA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/falkon-25.08.2.tar.xz",
+    "hash": "sha256-+39ozZTvJPdq86HkoHEZV+7nqVI5ubnEIjZ2maPMEVM="
   },
   "ffmpegthumbs": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ffmpegthumbs-25.08.1.tar.xz",
-    "hash": "sha256-LDAjg2OUWFF5yH9RZm4k5/W4OrtJLad8XPvDLN+T298="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ffmpegthumbs-25.08.2.tar.xz",
+    "hash": "sha256-0vF4G82w8cov5qu83pPA2EUH8M7iNlDf2U64obfpTIw="
   },
   "filelight": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/filelight-25.08.1.tar.xz",
-    "hash": "sha256-F/jPS0eMU9rpIeLFVJ4/fN3T2r7duPdcVR4tvvKa26U="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/filelight-25.08.2.tar.xz",
+    "hash": "sha256-nKR/6/reraoRurzmXBngNaW8dmYA0JeM5JRNnkFmFVU="
   },
   "francis": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/francis-25.08.1.tar.xz",
-    "hash": "sha256-2ZIt3S8LCspLM0kEUMLg1aARjyNSarx9E4z9j6i3s7M="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/francis-25.08.2.tar.xz",
+    "hash": "sha256-PBqs9qoCAlgigzMMtuih1OHlfvyc/JpUkqoGBlePKxM="
   },
   "ghostwriter": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ghostwriter-25.08.1.tar.xz",
-    "hash": "sha256-srJ+9dAuF0mF1Updpqbdhuy/LN90/03moMDmedMAjEI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ghostwriter-25.08.2.tar.xz",
+    "hash": "sha256-Xw0aUeB8pYZbM1I5qiDeV15M1XpJMpZtWpbY3/Pb1nY="
   },
   "granatier": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/granatier-25.08.1.tar.xz",
-    "hash": "sha256-xjtC75o+nswkJ9Cvbl60MnlDruspnzA5Z7Wx3QkGZ4Y="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/granatier-25.08.2.tar.xz",
+    "hash": "sha256-UjN/T3EdDkojbKyL2njB4JUjTEZfQdQL+SaF9dMfl4Q="
   },
   "grantlee-editor": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/grantlee-editor-25.08.1.tar.xz",
-    "hash": "sha256-EHsWjm8pb237vfO93H8yAB44uge1GDGheMVp+Mg4hzg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/grantlee-editor-25.08.2.tar.xz",
+    "hash": "sha256-+02OZHw2YaMGQ80yrUb1PJcuxvyAN2xNxRSx9lyj8M4="
   },
   "grantleetheme": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/grantleetheme-25.08.1.tar.xz",
-    "hash": "sha256-8Z2a4sS6I6Mwo9zqxyq38YVmU0tAh55UPF7GxyrX5/E="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/grantleetheme-25.08.2.tar.xz",
+    "hash": "sha256-xdtSGNuv2SXkaScoRYFBt6cbnpZ0usEchcho15LCTFQ="
   },
   "gwenview": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/gwenview-25.08.1.tar.xz",
-    "hash": "sha256-TZLu+P1UOTDP9oEAYrwdn/EDOUJHUWv+8e3NG9Z61nw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/gwenview-25.08.2.tar.xz",
+    "hash": "sha256-wYmWeg4h8HU1YOjYc4HoiPPZQ3AdtMHyG+2LW7ivHlo="
   },
   "incidenceeditor": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/incidenceeditor-25.08.1.tar.xz",
-    "hash": "sha256-4VZ1OZl1tzYXr1G3rVygfxBZCNKr7ahifn7BvcPkC9U="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/incidenceeditor-25.08.2.tar.xz",
+    "hash": "sha256-CWWB/XaMWwcaxK/mfJ6zdB4wm2AKcku6wSr2l0bGgJg="
   },
   "isoimagewriter": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/isoimagewriter-25.08.1.tar.xz",
-    "hash": "sha256-YIgTK++mS9F4nZzwef+gMaZsrUlMOXHv3Bz0w2hHEIs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/isoimagewriter-25.08.2.tar.xz",
+    "hash": "sha256-wfRRmrvrqtUlGa+V6Zr3jN4ZNv4Zl3BJWkY2hxpaLWA="
   },
   "itinerary": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/itinerary-25.08.1.tar.xz",
-    "hash": "sha256-O5XQGenqDGElP3aPXIAiQtveBiyH5CsvF4c1sELnOFM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/itinerary-25.08.2.tar.xz",
+    "hash": "sha256-VXA9YIjiWgrbgiSYJYnUl4TpIL6MDnnl9QwTzDKu1z4="
   },
   "juk": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/juk-25.08.1.tar.xz",
-    "hash": "sha256-OaJLXKtcc56fDu0xlU1Ih+llMffa0IQZPT/yzbDXjdc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/juk-25.08.2.tar.xz",
+    "hash": "sha256-KzlqgDeK5ygT0CmGtqNQLJdQZbSan+rzgkJsepZaSKA="
   },
   "k3b": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/k3b-25.08.1.tar.xz",
-    "hash": "sha256-h8zgViJfChrTPCZIyToNGvNRDen22tBjV8HZf9dyFTY="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/k3b-25.08.2.tar.xz",
+    "hash": "sha256-tOsu4GmpaPfcPsSCU5Wvdea/tInZaiiUjyLuUaNq+jU="
   },
   "kaccounts-integration": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kaccounts-integration-25.08.1.tar.xz",
-    "hash": "sha256-bsYs2zKpdjy1j+4Lw0ERaL9jTG2R16v3sesOfdS9qDk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kaccounts-integration-25.08.2.tar.xz",
+    "hash": "sha256-peBuAWaUm/LemVdTUX7bVT+iXu3Z7uWsMJ8vOsHZiO4="
   },
   "kaccounts-providers": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kaccounts-providers-25.08.1.tar.xz",
-    "hash": "sha256-kctPptEifxvBpRiLnAiTxjJ7Y0wq7v3zpRYpK59tYxg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kaccounts-providers-25.08.2.tar.xz",
+    "hash": "sha256-+XmuS9Ih7rybPEnNRmIE+R7xjBkVpNzoMgbzhK3Rr9M="
   },
   "kaddressbook": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kaddressbook-25.08.1.tar.xz",
-    "hash": "sha256-3fZKenBOGQtJ6UzFmCpAKI4zjYYw26h2sHgvKSvHIMI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kaddressbook-25.08.2.tar.xz",
+    "hash": "sha256-RbP8niU57R/LvM1FzkXpw2t1AQiSZZmCCRVfvOcaWNU="
   },
   "kajongg": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kajongg-25.08.1.tar.xz",
-    "hash": "sha256-JzAgmX7l1PqX0Ftw/N8xpopKO+F4/BGug4/cBE559uk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kajongg-25.08.2.tar.xz",
+    "hash": "sha256-vYNzVfQl5SDcST64u8YpC134OIQPiCuLou9dHHucHBQ="
   },
   "kalarm": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kalarm-25.08.1.tar.xz",
-    "hash": "sha256-o/OdrE0Ny8Yp32WWZV5vri1JETua//Pc0jvCJtfqJXY="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kalarm-25.08.2.tar.xz",
+    "hash": "sha256-f/WKJYoX31DqPaetfc3O4VBySBEU4+uxuFXrhcBl1nc="
   },
   "kalgebra": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kalgebra-25.08.1.tar.xz",
-    "hash": "sha256-0AeksrBKNroQqchNce5HI0mifnRyqLg1zqGtYBcu3Vg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kalgebra-25.08.2.tar.xz",
+    "hash": "sha256-Igi0+WWHbrSz9C6q4GxvNn/wc1skXZq6zy8sl1pxTxA="
   },
   "kalk": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kalk-25.08.1.tar.xz",
-    "hash": "sha256-Ys+ziljNezPf1e/h6ePEhsFhXh75Knh9TGPge413r5w="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kalk-25.08.2.tar.xz",
+    "hash": "sha256-9DlieqCYApCiu/eLYbGgPTi33hwaqnFwiGe7Xt190IM="
   },
   "kalm": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kalm-25.08.1.tar.xz",
-    "hash": "sha256-auycy9yOrMqO2ETcoKAHei6PrpfGnLPeBAV0Sipfi9Y="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kalm-25.08.2.tar.xz",
+    "hash": "sha256-0u6i7yr7oRkUpb3WPOBfePV7bsE8ShfJpVbEIkilb64="
   },
   "kalzium": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kalzium-25.08.1.tar.xz",
-    "hash": "sha256-ZOy6fwzIMz7lKPyVHlAOWR0mM4DnKvWeNrN2VKjhros="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kalzium-25.08.2.tar.xz",
+    "hash": "sha256-mfHaPrBK7jG0XZKLXdMKFnXcIEGUumQ/iXP0rm/bz+0="
   },
   "kamera": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kamera-25.08.1.tar.xz",
-    "hash": "sha256-FgbeJCp1uyYG06K1sekhEnXh8SKHr7vQGOn8DItPckg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kamera-25.08.2.tar.xz",
+    "hash": "sha256-/wOWIlPyoQjrDh9STSrPLZzJNFYUafuY9sgOkDKUoPQ="
   },
   "kamoso": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kamoso-25.08.1.tar.xz",
-    "hash": "sha256-xTR7sRF4mpsYjIXoH6wz52Crfv5/FN2wtompZXWuWzs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kamoso-25.08.2.tar.xz",
+    "hash": "sha256-Ry/NTfUXrzf5g+8RaJYcJzk8JeTFPwTkGibgfPRQTV8="
   },
   "kanagram": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kanagram-25.08.1.tar.xz",
-    "hash": "sha256-Q5d4whQ2bqBX/MpjedBwAWoxIMeoH2hQg/r669D8rgc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kanagram-25.08.2.tar.xz",
+    "hash": "sha256-57vmAV82DPVzR/pSaAa5QewDQ3AYGD1EizRk++34apc="
   },
   "kapman": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kapman-25.08.1.tar.xz",
-    "hash": "sha256-gj0TaJ2ew/9fmS/2JdH8brSBIxSDAYGhcD7UWRGEdV8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kapman-25.08.2.tar.xz",
+    "hash": "sha256-uz9Imc5G1AScr2Kr0aEOQl7xVsdLFncVhFjlHFmz0pQ="
   },
   "kapptemplate": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kapptemplate-25.08.1.tar.xz",
-    "hash": "sha256-HyVINS//hrMV6q1d86rpT4U+yL+RBVOyxIilDTI5e0I="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kapptemplate-25.08.2.tar.xz",
+    "hash": "sha256-qbfvgHc8d+nIHI9Rl5Cr2kD2rKF93sJA6cL0zcp8+UI="
   },
   "kasts": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kasts-25.08.1.tar.xz",
-    "hash": "sha256-0hx/hFlZkv928pd4nHOUTHgV50bi02eS0krQ6udYMDo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kasts-25.08.2.tar.xz",
+    "hash": "sha256-sNpJl2/RJszypKty9VDIs079tYgwwMHvRDcaaFt9O5k="
   },
   "kate": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kate-25.08.1.tar.xz",
-    "hash": "sha256-a1+dJA2lp2aOJkPkFTq2O/eELsBgXV1Ys/WqPl8r6OE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kate-25.08.2.tar.xz",
+    "hash": "sha256-te76UZaQmD75K+jMMOr6zh/IyfIl2dhRpcGBmlJjR3A="
   },
   "katomic": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/katomic-25.08.1.tar.xz",
-    "hash": "sha256-QlIxy1y5BHp9fsOFtxWIRJFKN+DACCK8um41eE8Xkoo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/katomic-25.08.2.tar.xz",
+    "hash": "sha256-JborSTaM/p0tQTlvB9A3M0g57rZQLnHi+o+bpld9PWs="
   },
   "kbackup": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kbackup-25.08.1.tar.xz",
-    "hash": "sha256-oHd0GDiJhGNab0tENCoJpTL38yZUXqwSD/MtywTaL0s="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kbackup-25.08.2.tar.xz",
+    "hash": "sha256-VMeu3w0exMzduCL4MwM10Mv07ED2RJmRXwD+8MAwuLE="
   },
   "kblackbox": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kblackbox-25.08.1.tar.xz",
-    "hash": "sha256-WGZHkZ78AkAv7Jq3dGoKZDPtvcRov/iYeNRMRgfmlyg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kblackbox-25.08.2.tar.xz",
+    "hash": "sha256-fh+GT6gzJpOlE3WiDvxX1Nk94rRLhj/vi2ApFChZNiQ="
   },
   "kblocks": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kblocks-25.08.1.tar.xz",
-    "hash": "sha256-keTQmj96+dkemXSkFnkCAO/FGfjaE0cHXh1KXM6NTP8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kblocks-25.08.2.tar.xz",
+    "hash": "sha256-VGwjpKn5b7PLTGjFvZlosuDdwX37vRjeHDPvM2YOnv0="
   },
   "kbounce": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kbounce-25.08.1.tar.xz",
-    "hash": "sha256-yHzkuuXkdCYg6EgMRGbaMaGNOP3Jhl603BPCjwPUmfo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kbounce-25.08.2.tar.xz",
+    "hash": "sha256-4PVacun5C/s3yq6n08UTxbj/U/c51P4D//X17As6rbg="
   },
   "kbreakout": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kbreakout-25.08.1.tar.xz",
-    "hash": "sha256-+T8ODk+417w6UQjBk76veDZr5FBCLJTl3UJ/X4+a0tU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kbreakout-25.08.2.tar.xz",
+    "hash": "sha256-R8dSNSna4mN2vizPmOteMW7oVqrFLjamurUepf0+7gA="
   },
   "kbruch": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kbruch-25.08.1.tar.xz",
-    "hash": "sha256-stupm3A5ypinfVbQiLqg8xVm3ttf+sybiMj9F6LQV3Y="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kbruch-25.08.2.tar.xz",
+    "hash": "sha256-sLTn/am2A7rMLGKau82RQGnGxkonQX+tIjzYMl2j0Sw="
   },
   "kcachegrind": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kcachegrind-25.08.1.tar.xz",
-    "hash": "sha256-ZeuG7iDP5fnGhVTiB1j6kHz8mFGAixRBUZJhJWD2cIU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kcachegrind-25.08.2.tar.xz",
+    "hash": "sha256-jVDAcaI9tirOzfItbpQ5aqA+TV/5esx9K+hIY7NPv8g="
   },
   "kcalc": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kcalc-25.08.1.tar.xz",
-    "hash": "sha256-+pqJKsU53CUOS9skM1jYWaoCS/ZUeVdsWgica0Q1wVU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kcalc-25.08.2.tar.xz",
+    "hash": "sha256-kn1cs9Z+MS8UeAWYhvsXqH9iGKArOFlN8WQ/fFi/B4E="
   },
   "kcalutils": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kcalutils-25.08.1.tar.xz",
-    "hash": "sha256-dPsBW++9CNRJ8f8sOSGCZ6bN5+3j4oFCq7py1erRKwg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kcalutils-25.08.2.tar.xz",
+    "hash": "sha256-t7YK2AjaF3f2+QWzPodNp3oG4L0jVb9XejDpTjDGCKM="
   },
   "kcharselect": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kcharselect-25.08.1.tar.xz",
-    "hash": "sha256-X7N1bW04iUfaLSsftp22YJgj8MQ7RkuIw+yfTw0T1hg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kcharselect-25.08.2.tar.xz",
+    "hash": "sha256-3RUCQnrobAS5PVPUwrqQaaYMtSZ21CAQtAMdGQghjlA="
   },
   "kclock": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kclock-25.08.1.tar.xz",
-    "hash": "sha256-uqNSyboXX+WkO+PwPxo5AJdT92iYuy1y8+Yl/VHggMQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kclock-25.08.2.tar.xz",
+    "hash": "sha256-4u4DWOAWgHim49h2bntnOyLFvHhkASoFt5Je3bnpGtw="
   },
   "kcolorchooser": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kcolorchooser-25.08.1.tar.xz",
-    "hash": "sha256-kHMCwDfuKRdw5W/5wOOzpUE6QNmk0DUtyPiCaF1zKSE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kcolorchooser-25.08.2.tar.xz",
+    "hash": "sha256-tj/Nphft9sIOA6Qqh8zKB+C5pSKslGBV4/mPVjlDcxU="
   },
   "kcron": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kcron-25.08.1.tar.xz",
-    "hash": "sha256-tBF+ZCPCC+UVBWdXCh3DsDYSFYdXznRAh261MKWijFY="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kcron-25.08.2.tar.xz",
+    "hash": "sha256-8Ity7bspzLYaizfEPC8lMDovNo38HT+cZfdDTpzRloM="
   },
   "kde-dev-scripts": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kde-dev-scripts-25.08.1.tar.xz",
-    "hash": "sha256-RzKsU/kea3DkhJFvv70uZwkmCzhf3NL7Sdy3hUOD9vc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kde-dev-scripts-25.08.2.tar.xz",
+    "hash": "sha256-4dcrwyEPtWjy7/2xuz+aWMTad4rxuksAXhOOmqF6Nek="
   },
   "kde-dev-utils": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kde-dev-utils-25.08.1.tar.xz",
-    "hash": "sha256-KOrlbXEV74Xhk8aXEtyhim/vn3tzOZffSyH1RR2snbM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kde-dev-utils-25.08.2.tar.xz",
+    "hash": "sha256-JobJjo+CfOM3Rjp0ZVQ1djK/6aXfo6hOXFX273stMkc="
   },
   "kde-inotify-survey": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kde-inotify-survey-25.08.1.tar.xz",
-    "hash": "sha256-GsU/bQ+mIi5WEY0pfswEaPHStO/qw2W3SLhCJ2GxhTc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kde-inotify-survey-25.08.2.tar.xz",
+    "hash": "sha256-R75EgYmcWinoSEm5/1ZLQyBBhvwGnekCXqCUiY+8n2w="
   },
   "kdebugsettings": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdebugsettings-25.08.1.tar.xz",
-    "hash": "sha256-11WvC3g5/xWBsU1OVA0t6yESfeVzwOc0DVKHnsKDK7E="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdebugsettings-25.08.2.tar.xz",
+    "hash": "sha256-Brt+QdxF28yKOBwxbSPw+yAKnMbH8Zrrm021dg4e8+0="
   },
   "kdeconnect-kde": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdeconnect-kde-25.08.1.tar.xz",
-    "hash": "sha256-ijQL3EinVNEqk48jGjZvMI3iEhYU52KLhqG7+lCdNR8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdeconnect-kde-25.08.2.tar.xz",
+    "hash": "sha256-5CRbagY9bfDhI/1nwGX1wkmU4hs0lYnNplleSAuRawk="
   },
   "kdeedu-data": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdeedu-data-25.08.1.tar.xz",
-    "hash": "sha256-QBLvmlbLW1N74/w11IfVrVoI0L/H0wnuXEEEQJD82m8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdeedu-data-25.08.2.tar.xz",
+    "hash": "sha256-sTjppV2QE87JhoPVml0BD50xk9jOFj9Z1aYSa58B+m8="
   },
   "kdegraphics-mobipocket": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdegraphics-mobipocket-25.08.1.tar.xz",
-    "hash": "sha256-GUVhJvTR/QwZoKSE3CfV3YY5m8mhRNerietkebEQySA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdegraphics-mobipocket-25.08.2.tar.xz",
+    "hash": "sha256-eZrzukGQMTOXOJMwZFw/oA9CkBf3M4QzyNSr7lWtZNI="
   },
   "kdegraphics-thumbnailers": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdegraphics-thumbnailers-25.08.1.tar.xz",
-    "hash": "sha256-DASOTcGQowqitMYxaxhtlGJBitrSKm41NbQNQIW2ZJ0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdegraphics-thumbnailers-25.08.2.tar.xz",
+    "hash": "sha256-AuH8XSp3rZxXFz3q4jM6Cj8ERG58z2gvH2awmQLwGt8="
   },
   "kdenetwork-filesharing": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdenetwork-filesharing-25.08.1.tar.xz",
-    "hash": "sha256-pjrCaauNE2PYig3wgw45t0vAbwpg/RJgYrar29/O2u8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdenetwork-filesharing-25.08.2.tar.xz",
+    "hash": "sha256-km5A7fwYnOWlBDwyO4NqzOoPXU+RFwj/QUWYQLmWYO4="
   },
   "kdenlive": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdenlive-25.08.1.tar.xz",
-    "hash": "sha256-TKltKA2zlRD/QsAH2Qifr80UHMYb3dsZAqsmg6NBV/s="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdenlive-25.08.2.tar.xz",
+    "hash": "sha256-RkUpuuXF++dHPb0DCPqMNYj2jye1yZZErRgynaVXuNk="
   },
   "kdepim-addons": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdepim-addons-25.08.1.tar.xz",
-    "hash": "sha256-99GuLOdpJ4mGbsZ9jfvZhMddAtKaLa4FbfNF+nTR1G4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdepim-addons-25.08.2.tar.xz",
+    "hash": "sha256-0UWCSIgZZTZgMFE+DheJzTiqB62Zfua3vB18Y42Wz4c="
   },
   "kdepim-runtime": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdepim-runtime-25.08.1.tar.xz",
-    "hash": "sha256-wvQC+TTTIGauPZgXbUHB3pIE0U6QLVAig9gDY3tLOes="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdepim-runtime-25.08.2.tar.xz",
+    "hash": "sha256-wDD5iFTjHZJwcc1LS7wtl3ktTO+6xUiqbNddsGAlEso="
   },
   "kdesdk-kio": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdesdk-kio-25.08.1.tar.xz",
-    "hash": "sha256-mV7QvAenwFVb+dw6h8wCDHQvKMEzK4TCwRe/ROU4AU0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdesdk-kio-25.08.2.tar.xz",
+    "hash": "sha256-C5y8kWb0mC4JsQmNvLEB0xl5/08HLQ1kqepj9SwmSXU="
   },
   "kdesdk-thumbnailers": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdesdk-thumbnailers-25.08.1.tar.xz",
-    "hash": "sha256-OJMc5OrksaFnkGaONof+cybPvs2/dHYr/0vZAXbZqx4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdesdk-thumbnailers-25.08.2.tar.xz",
+    "hash": "sha256-WL9S2IGmTuQosO6dAo7f8G6+h9kiWE4m13r86B7Aw7M="
   },
   "kdev-php": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdev-php-25.08.1.tar.xz",
-    "hash": "sha256-rWR+9BGqiwQa0BmCuIEALxA+OU81ewGFr30gLDuqUAw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdev-php-25.08.2.tar.xz",
+    "hash": "sha256-7m4IJU6vEeZ97LsY5sFyxQMELahAOAmTgryhJm47mQ0="
   },
   "kdev-python": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdev-python-25.08.1.tar.xz",
-    "hash": "sha256-ZauwrfZFbP0ZGsBWm7mYjHtBqJvTciaTd6Ltndb6/ns="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdev-python-25.08.2.tar.xz",
+    "hash": "sha256-ESl9BcQX+ecQjtOh8gVDbnWbqUWcPG9PlHNZ1nZRQsU="
   },
   "kdevelop": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdevelop-25.08.1.tar.xz",
-    "hash": "sha256-ovTH7M0NC8Y/TAc9QHyZGJz3OA72tw9t6bykYpUQrCU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdevelop-25.08.2.tar.xz",
+    "hash": "sha256-uHkj1tN95TiPNsLprmbhsJa59CW/n6D7+WNo9q9GWyk="
   },
   "kdf": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdf-25.08.1.tar.xz",
-    "hash": "sha256-qskl5Ec607cXwwwwjxUvBqQdEhA10TXzJF9ku4g/okA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdf-25.08.2.tar.xz",
+    "hash": "sha256-fFri8/WEG706a2XjBN+QUjAcY+Bj6dFeyf+oW34bAds="
   },
   "kdialog": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdialog-25.08.1.tar.xz",
-    "hash": "sha256-Zl+ZpLInAtRT0ITW1JkMshHUAstmwVS992HmrmR8sUk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdialog-25.08.2.tar.xz",
+    "hash": "sha256-+cJGtN4tfkBqHJk2G41/qaOm1uzewuVVhmceq0zmQqY="
   },
   "kdiamond": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kdiamond-25.08.1.tar.xz",
-    "hash": "sha256-J3UwYtiAjkaXon9EeO237+SdFuX+yzLJcaufKJN0hdY="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kdiamond-25.08.2.tar.xz",
+    "hash": "sha256-ZpqXyFs43+4gmu2zWEP1oiDw8zPRZIp15mm7jLsb7e0="
   },
   "keditbookmarks": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/keditbookmarks-25.08.1.tar.xz",
-    "hash": "sha256-4g7jX7tpd6Jy5QEM5xLuMgDqLkLfUfzHF6T4F+B4Bgo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/keditbookmarks-25.08.2.tar.xz",
+    "hash": "sha256-wwkul/fh0cKxEUJvgT4frYjqc/zbn4vO/lRBj6LyLf8="
   },
   "keysmith": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/keysmith-25.08.1.tar.xz",
-    "hash": "sha256-v0rtoORZk9O9dt7KXtyFIW3bDb3LMJ6/VSDzPRzVctM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/keysmith-25.08.2.tar.xz",
+    "hash": "sha256-ZiiqtMwrtCeLdNAeffv0KV113Ve10gqvPvCOWmDx4vM="
   },
   "kfind": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kfind-25.08.1.tar.xz",
-    "hash": "sha256-BhVbMJ+6ddzTc6hr1fifCEJUVRaEcMf2m2LwnwXFpOE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kfind-25.08.2.tar.xz",
+    "hash": "sha256-HvgdtBOG/MaAXz/zf1AqY42kEJVNBQ+v40y3bCDu1QE="
   },
   "kfourinline": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kfourinline-25.08.1.tar.xz",
-    "hash": "sha256-Gh1wkBJTPz63S3zVSCHFIn0FSEsfDvjLagpIwlfSAkE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kfourinline-25.08.2.tar.xz",
+    "hash": "sha256-7I6wYJoswqS7FKz4MjTdNsRgYOHoi04VtfVnr/+VIss="
   },
   "kgeography": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kgeography-25.08.1.tar.xz",
-    "hash": "sha256-nFAGjzhETIVSLUGbpxqaVUnKX4aInY9f7wf+ZE7nGHM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kgeography-25.08.2.tar.xz",
+    "hash": "sha256-V7sE53RPoB4rO5sqMy9DTHkgOUbg4yaNt5oC8intIj0="
   },
   "kget": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kget-25.08.1.tar.xz",
-    "hash": "sha256-Z63twusu8k4w8zrZn5VWJjwoxD0cpxgyP+0R0MNm4l0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kget-25.08.2.tar.xz",
+    "hash": "sha256-YhTVgBrOpaen8eh8JoxhdjchMpe9OqgXCKbpfDs3ch8="
   },
   "kgoldrunner": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kgoldrunner-25.08.1.tar.xz",
-    "hash": "sha256-Ygc3f+y+MCQ1xflCZznkiMJWtzpfe+RYvpqFRhpD/ZM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kgoldrunner-25.08.2.tar.xz",
+    "hash": "sha256-ePuHxhhHeX79SfLh0QeEu+ez/+TBiU6GXXwhjQcLERY="
   },
   "kgpg": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kgpg-25.08.1.tar.xz",
-    "hash": "sha256-w6/uR2xh7NMiUCIXzpf6TcwW2rOfd5PDG+K+6KwkVbU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kgpg-25.08.2.tar.xz",
+    "hash": "sha256-OZTEwUaMAoaLWLImYLuqyEX9QgNIjWj2rJFcBKYWfEo="
   },
   "kgraphviewer": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kgraphviewer-25.08.1.tar.xz",
-    "hash": "sha256-2XJsPmcwOZefLwZ5Hyj/SQKHes1ZcmHwY4P0gQWSMaQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kgraphviewer-25.08.2.tar.xz",
+    "hash": "sha256-bqzj6xA9HmILLYMuU5CTIwHc/aKgwUSdWyw2oVY3Kyc="
   },
   "khangman": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/khangman-25.08.1.tar.xz",
-    "hash": "sha256-3Ee3iARDZvHncxyurJthwxDbbuf2O3N9PfrGxhLV5UM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/khangman-25.08.2.tar.xz",
+    "hash": "sha256-rIodkzSHyWdcaQp5NW2/BXXIjTSmWzby5vzGqgIMF/0="
   },
   "khealthcertificate": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/khealthcertificate-25.08.1.tar.xz",
-    "hash": "sha256-YBzt7bUUsxGQiWFG/bUcbuKr5wxKmAlNuDU1qk9hd0Y="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/khealthcertificate-25.08.2.tar.xz",
+    "hash": "sha256-bngpKnIR2pcd/jazEd9RcwDRvibhavaehlCUA9UPJ6U="
   },
   "khelpcenter": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/khelpcenter-25.08.1.tar.xz",
-    "hash": "sha256-fVcs+XOnnv55sdEp0b/wHP20BBaDjUIeE8cEow6HIK8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/khelpcenter-25.08.2.tar.xz",
+    "hash": "sha256-63nlRUk3t7r0REJKwCqXV5q4B1OQjbvrVR7dcfZ4sNo="
   },
   "kidentitymanagement": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kidentitymanagement-25.08.1.tar.xz",
-    "hash": "sha256-6hjbYOdS2fiD4KfT4jxuaJzn6JK9dOH91xW3vT+o+00="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kidentitymanagement-25.08.2.tar.xz",
+    "hash": "sha256-15I5E6TYsNn+7L4th4Pd4PcRcLNRIzzkfdrL3bC965E="
   },
   "kig": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kig-25.08.1.tar.xz",
-    "hash": "sha256-8lphpIG4mlpX3uYWvBuzUEnJrCZzskgLRyPw4MfBX38="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kig-25.08.2.tar.xz",
+    "hash": "sha256-YNOAQBVvOwEmOI2UBegNRrUu/E+4lUMuTmGHnQuz+fM="
   },
   "kigo": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kigo-25.08.1.tar.xz",
-    "hash": "sha256-mZcms9eTk99jEP7tCAP0OKAvD6o5qQn15VjguFMQVP0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kigo-25.08.2.tar.xz",
+    "hash": "sha256-lyv55XsYItZ2YmFl+/E7pBhidSe82VxgtbrI5M/3Jp8="
   },
   "killbots": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/killbots-25.08.1.tar.xz",
-    "hash": "sha256-aO46vA/3GhzyHFRdbPHxXE9Ws21eNnH5VtsV6EdCN58="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/killbots-25.08.2.tar.xz",
+    "hash": "sha256-PhdZcV0F3Fz3OnJ646bEeqPZ0RI0fMehXk5ZelHgzPA="
   },
   "kimagemapeditor": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kimagemapeditor-25.08.1.tar.xz",
-    "hash": "sha256-+llyXCRyE1fiF7ENj44n06wpk+kGWIQQLGNSV9F7OR0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kimagemapeditor-25.08.2.tar.xz",
+    "hash": "sha256-+DnGsk2X0PDdqP4btWB9h+ya7kddRD8Fuj0e7J9dY1M="
   },
   "kimap": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kimap-25.08.1.tar.xz",
-    "hash": "sha256-eiO7MYdq8UoEZzStsofQrvm9dgTGYbMlxLt9rVF1MnU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kimap-25.08.2.tar.xz",
+    "hash": "sha256-/9Sud0FwN/NldnKqLKFBXQr1V64pwad6hJbmFqYw6Gc="
   },
   "kio-admin": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-admin-25.08.1.tar.xz",
-    "hash": "sha256-X5+pnQJkkGtXJve8XXENH2Br27if55US9D2tHo1kh28="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kio-admin-25.08.2.tar.xz",
+    "hash": "sha256-tY42MP0RT5pEPXKcJjdAIT8QiAL2E2S5yVlZ0zi7n+c="
   },
   "kio-extras": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-extras-25.08.1.tar.xz",
-    "hash": "sha256-qsR1Lyt8l4+25q4OaIpjoQykgxuX2faUfOe0nGSLbNg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kio-extras-25.08.2.tar.xz",
+    "hash": "sha256-ho+fLg9XJyU4fqMR8ZnS+gRKzANlbzdR58omQAhhN18="
   },
   "kio-gdrive": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-gdrive-25.08.1.tar.xz",
-    "hash": "sha256-YLv8UfUsBsByoIkLbB6obiFw07amDIFxJ4kdwhRBIpo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kio-gdrive-25.08.2.tar.xz",
+    "hash": "sha256-5sNxWCRU9TqbgH8ODDQMFV1h+so88aJHwY+g5PDRYyU="
   },
   "kio-zeroconf": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kio-zeroconf-25.08.1.tar.xz",
-    "hash": "sha256-gFUKu6AE7p21jAcaRpnHaz5s4IPs9sy8JoczpmqHR3A="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kio-zeroconf-25.08.2.tar.xz",
+    "hash": "sha256-eD33N5dHimorDVSrxm27wZeKqKnaSCWxw8h+TYHrCrI="
   },
   "kirigami-gallery": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kirigami-gallery-25.08.1.tar.xz",
-    "hash": "sha256-aPET0axMUDRBmom8rzNE5JnzsifN8n3uDSsNa95u9SQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kirigami-gallery-25.08.2.tar.xz",
+    "hash": "sha256-t6orBu29tawT/o0ogVd4S0BlLEaResFP1ryMYosqEug="
   },
   "kiriki": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kiriki-25.08.1.tar.xz",
-    "hash": "sha256-OqAcLB8TjIXvMwOFM5msBQXDE2zrWz3uzaGiqELEkUU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kiriki-25.08.2.tar.xz",
+    "hash": "sha256-/F7pUItS+uwL8dzbRhcMCy7+erPzm3vfY3T7XOQIS0Y="
   },
   "kiten": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kiten-25.08.1.tar.xz",
-    "hash": "sha256-KlfVcY5yqt3+Nt+F83LNGzK6RIcWN+flXEPMN676lGA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kiten-25.08.2.tar.xz",
+    "hash": "sha256-YeytqWt3xmvWJQBiIomo13Aaho73170w+mIIH7iDZXI="
   },
   "kitinerary": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kitinerary-25.08.1.tar.xz",
-    "hash": "sha256-ksDUlgadvA3n74w2BlDzNQ0uCm0T7gKBRjPLp/xwA+M="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kitinerary-25.08.2.tar.xz",
+    "hash": "sha256-4P2xwp88du5RlyeOVbasLB7AuB6Awmhb3TSzDLWSWG0="
   },
   "kjournald": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kjournald-25.08.1.tar.xz",
-    "hash": "sha256-WsONCa8XTlGUGxSQgZiLwYnChnJFOq8Z9OOqekgka94="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kjournald-25.08.2.tar.xz",
+    "hash": "sha256-JJU+F9pt+tjGN8ScimR7xim8aM9h8lDcEDbReJuXM50="
   },
   "kjumpingcube": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kjumpingcube-25.08.1.tar.xz",
-    "hash": "sha256-J9OQppUvnrJPvKrmojrZozy6WeLmTFL5r+zfK19LI40="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kjumpingcube-25.08.2.tar.xz",
+    "hash": "sha256-kf+2hyOpB2BJ2yyunbHBMBwSR/BMnfcPPdtNeoUI1aU="
   },
   "kldap": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kldap-25.08.1.tar.xz",
-    "hash": "sha256-ATl89MTCeiqd4NgevluJ4r0PbjxXgAL6UB2x0LPPcDk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kldap-25.08.2.tar.xz",
+    "hash": "sha256-kgZ7nNBjw/2X9nBheHgZUbmmKGG/MWBK+/P9BMS35Uk="
   },
   "kleopatra": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kleopatra-25.08.1.tar.xz",
-    "hash": "sha256-JwgRU80p/zAEVMobzU2ldUHQelKpdBvNj6vCoJS0vfg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kleopatra-25.08.2.tar.xz",
+    "hash": "sha256-FoNYJnSLT/+cuube0YGbGMNCL/YNohxqat3Sff7rT8w="
   },
   "klettres": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/klettres-25.08.1.tar.xz",
-    "hash": "sha256-kDfUlkME4AWCaUFVUsE1nIm+CjSSDy9uwICsAzV/GBw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/klettres-25.08.2.tar.xz",
+    "hash": "sha256-p7VvRvkeAnJGQrkys1AgubxlL+ARJuHwEfz55sxEkMM="
   },
   "klickety": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/klickety-25.08.1.tar.xz",
-    "hash": "sha256-gPJXq5b+lYR/9GPv/hDYcqW9XJbVSooKCeNXdA68ykM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/klickety-25.08.2.tar.xz",
+    "hash": "sha256-JmhLJpoHKmdssz6KwkkCcoCvBvaEyilYq4b/8Zzn0lo="
   },
   "klines": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/klines-25.08.1.tar.xz",
-    "hash": "sha256-IKHFQfPDKnsfihmsV5FG6z3/ML35dh/0an2gTedtNEI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/klines-25.08.2.tar.xz",
+    "hash": "sha256-CXCgFkpD0ydEF+IRKbqTQI29A8sizHeOEersrmeY7l0="
   },
   "kmag": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmag-25.08.1.tar.xz",
-    "hash": "sha256-KBsd1ewfuyoeocnWGrcG0ncBYgnZBt2kfyK+tnnnfE4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmag-25.08.2.tar.xz",
+    "hash": "sha256-8zQ5mKa4hEU/yXOOek9WD3FuNKUyj58N8SXutTJ0wIE="
   },
   "kmahjongg": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmahjongg-25.08.1.tar.xz",
-    "hash": "sha256-9ZqZG8prCmSPwrZqfctO7ATbMXrc1qP1VPfP8KCL5fo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmahjongg-25.08.2.tar.xz",
+    "hash": "sha256-7ER5SNKpmgc5pjjpJIVi5FRQOXgFElXTMlCOnoTh3wY="
   },
   "kmail": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmail-25.08.1.tar.xz",
-    "hash": "sha256-T3GRO97OsZWYIplIUwX521aq64kyZskSnhrtnUhYYdo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmail-25.08.2.tar.xz",
+    "hash": "sha256-I+Z9+IMbvLKh9SZA51CQBFW1FFl3VjwCFJWmL/MdH/8="
   },
   "kmail-account-wizard": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmail-account-wizard-25.08.1.tar.xz",
-    "hash": "sha256-EZ8Yd/wumDkHgu+R5ZcT7ZlSbKWULfR5AUvUBEX3WEU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmail-account-wizard-25.08.2.tar.xz",
+    "hash": "sha256-dQeRJ0qN3JkUL0vd5lMixbmL7IY0puRxk5yVlI3lM7c="
   },
   "kmailtransport": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmailtransport-25.08.1.tar.xz",
-    "hash": "sha256-9arWjkbE8eRckT1M/PfQrdCBHkwZGZVdB8BDGsW0gZA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmailtransport-25.08.2.tar.xz",
+    "hash": "sha256-9vnYr/JlTGqjE1gFlom5sQhGz+BeU0Rfy5WLKw/lt5Q="
   },
   "kmbox": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmbox-25.08.1.tar.xz",
-    "hash": "sha256-JERYhfqc3GVa9ow5SGZgaKRMVKXm6u4Mt0PcyJJtZ24="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmbox-25.08.2.tar.xz",
+    "hash": "sha256-KImwM4BLm7vEzonJEmPx1mHmUZX9PnywKcza6vLhuSs="
   },
   "kmime": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmime-25.08.1.tar.xz",
-    "hash": "sha256-PO0xHMXrp4HSB3MNmZZCRo2t5wJQsiHJ4As/onXkX1k="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmime-25.08.2.tar.xz",
+    "hash": "sha256-99K6VbOqEukEiSIJrZ/icc1aOljCnDiibdIQA6pVDq8="
   },
   "kmines": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmines-25.08.1.tar.xz",
-    "hash": "sha256-etGBaQci5eVHv3kwlz6gUln9IEchBdshm15GRMMltss="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmines-25.08.2.tar.xz",
+    "hash": "sha256-FWhc4f+cJOm+6U3rnDnTXyfnVh/LDdjN5W9xnqjw+sU="
   },
   "kmix": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmix-25.08.1.tar.xz",
-    "hash": "sha256-o+1rrrNEwXG+Trb5Dn9ZLnggrU7vNFghG56vE1/NhgA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmix-25.08.2.tar.xz",
+    "hash": "sha256-YPjTZTDBdqImDq5nSqwuckFQjcrWKH/7v6r6V5QqZec="
   },
   "kmousetool": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmousetool-25.08.1.tar.xz",
-    "hash": "sha256-8nWrTgNIK8csbTnu5r1arWkoZ+rVNYctY23lNfrze2M="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmousetool-25.08.2.tar.xz",
+    "hash": "sha256-5GBrMRCNh7v6c1oJ3P0AWEI3of+NcIxSN91mLQFK6r8="
   },
   "kmouth": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmouth-25.08.1.tar.xz",
-    "hash": "sha256-hm3dHxk27i33uQgX6QUnZV1XDYDNwE1s05GOI0ycOFc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmouth-25.08.2.tar.xz",
+    "hash": "sha256-FC72jT0PxfKA0geHYZVdBaa7tZ6yxZrX0wwAk/JTaw4="
   },
   "kmplot": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kmplot-25.08.1.tar.xz",
-    "hash": "sha256-GilAbYA7bx58XDUoXvdqRFMirpQJGbi79cNIHimOIxE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kmplot-25.08.2.tar.xz",
+    "hash": "sha256-Anyx9LAOPTpQYseR7pEIul6DcX/iMQ1vM9j87uoNkeI="
   },
   "knavalbattle": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/knavalbattle-25.08.1.tar.xz",
-    "hash": "sha256-vk3uI0bT83guZPexN6eKPeax6OD/BK72X2LjI7Xx7uk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/knavalbattle-25.08.2.tar.xz",
+    "hash": "sha256-An4NjaYLt44qC7j3tBAwtWxd6jxHtJOUyD6QTgtfdso="
   },
   "knetwalk": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/knetwalk-25.08.1.tar.xz",
-    "hash": "sha256-cY4fffK1cfAU6MnGqpt/gwFxZk7hAdxMf3mOx+4umxM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/knetwalk-25.08.2.tar.xz",
+    "hash": "sha256-v8GAwbqLVEzPC16JS9uyN5VAp3YxFrxWDiuaUgVBBPM="
   },
   "knights": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/knights-25.08.1.tar.xz",
-    "hash": "sha256-J/XO/opBx8ruSErOPq3xHI9P7DvOVwkuKb7tZ2aEYKo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/knights-25.08.2.tar.xz",
+    "hash": "sha256-S3SYsOFeGYRiLK6tFiKZEbAyIVZawc35XCmWm5BK+g4="
   },
   "koko": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/koko-25.08.1.tar.xz",
-    "hash": "sha256-Fsk4rPr8NUKZKzypR7VGouuy2Z7rlKxgpwjo0BdvRco="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/koko-25.08.2.tar.xz",
+    "hash": "sha256-xhtQqEo94Iph7je7fmIER5X57EyGXrNXqFSSvRRSGn4="
   },
   "kolf": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kolf-25.08.1.tar.xz",
-    "hash": "sha256-pDPTiZBI3xwU6oBzA+FvdmFr4TcTn8hZzJK/Ovh/40o="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kolf-25.08.2.tar.xz",
+    "hash": "sha256-0fLsgPZaEWVCtBECQfGdKT8Qhb+jV//OeglYp6TIx6s="
   },
   "kollision": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kollision-25.08.1.tar.xz",
-    "hash": "sha256-gl4vz9ptQEVpeUZjP1ze6PjOPNZqR5mKPZ8zMogNLC0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kollision-25.08.2.tar.xz",
+    "hash": "sha256-WPQsUDkCUE5NhULz4i2dU7d/b4FEuVqlZxnG+E4/70o="
   },
   "kolourpaint": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kolourpaint-25.08.1.tar.xz",
-    "hash": "sha256-0D6sv9pW+EwLPkutF0DBkjuREH5oNzKlSQgJC91ivRc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kolourpaint-25.08.2.tar.xz",
+    "hash": "sha256-Ltr6ld26OUX1TzTlxhgnLsrNTGDV9avnCBnM8Gz2Sc0="
   },
   "kompare": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kompare-25.08.1.tar.xz",
-    "hash": "sha256-VfsX+DN993nOzsn0qFtuIlxjBBTGV99R9bJeFY4j4Bc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kompare-25.08.2.tar.xz",
+    "hash": "sha256-B46EKx+MKyfJwZUvoTRo4Luxa3cPy0KG6C/IkTlWk7I="
   },
   "kongress": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kongress-25.08.1.tar.xz",
-    "hash": "sha256-5avU9faGM80OH+s0Z+eeLT/xc8gcg9a1ZZBLHrdC92A="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kongress-25.08.2.tar.xz",
+    "hash": "sha256-HCo0kD444lchYnb0vDhzL50Wvd0Lqk7G3vT5kEE1ttc="
   },
   "konqueror": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/konqueror-25.08.1.tar.xz",
-    "hash": "sha256-hR9bNWzX8dQ+ij9DXp7ySdzcLaQ5B9fjCFHDKGHVvuc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/konqueror-25.08.2.tar.xz",
+    "hash": "sha256-M29xFdQPIevLT/De9T6428ZRVEpbN9OE7F5xSuFfqKA="
   },
   "konquest": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/konquest-25.08.1.tar.xz",
-    "hash": "sha256-urzVGKQUzW7JVANaAWp+QXL6GTkeTBX5TLJ5x0peNuw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/konquest-25.08.2.tar.xz",
+    "hash": "sha256-0noUGcNQNv/pyzTzooafXo7PV40Bq7A9DVrRWiE93A8="
   },
   "konsole": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/konsole-25.08.1.tar.xz",
-    "hash": "sha256-YJEf56vhPfzOGm5Pl9pv0SEiREvmq1pNAnjQl0EFPOA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/konsole-25.08.2.tar.xz",
+    "hash": "sha256-Ig+0SgLl3TEQvH2KBPTXyRC8mbWxh3o2vv0G0eZf43c="
   },
   "kontact": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kontact-25.08.1.tar.xz",
-    "hash": "sha256-Qmpn7DJoGco5FpTL1BSpZ1oBUFw96CYm70AxrOkXk88="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kontact-25.08.2.tar.xz",
+    "hash": "sha256-G31bfbQu2P8D3eWnpUm8/ni5o9t792zn7Tl+ZJrAeRI="
   },
   "kontactinterface": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kontactinterface-25.08.1.tar.xz",
-    "hash": "sha256-3cQ4dQkdzxsUZDwsAe+GwJ4eyDmpvSOfynsBYri/Tgk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kontactinterface-25.08.2.tar.xz",
+    "hash": "sha256-6l6yL+uHVMUO1KGn4WWYZ2wGtS15/mMln+/iHlLJcyk="
   },
   "kontrast": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kontrast-25.08.1.tar.xz",
-    "hash": "sha256-Y3bqkWNduOsk3SN5it0lt+cnDwxmSm8P9UP+DLuCQx4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kontrast-25.08.2.tar.xz",
+    "hash": "sha256-tuyd5u/iPFvgx9lFqeLgq4bgP3+WQPwe+YFc+FZOBa0="
   },
   "konversation": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/konversation-25.08.1.tar.xz",
-    "hash": "sha256-XNGfjEz/PxSvXeO9ZY1vmUHGiZ4zoE/8AmfrNKFNlTo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/konversation-25.08.2.tar.xz",
+    "hash": "sha256-Sg5j1we9Of9uqRXXVMvKKvEcqNapO7atEGrFbiK086k="
   },
   "kopeninghours": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kopeninghours-25.08.1.tar.xz",
-    "hash": "sha256-PNr79MLDYMo9G2PWsIwLcQftzuCQTa9rb6WJFi6drQs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kopeninghours-25.08.2.tar.xz",
+    "hash": "sha256-D605x3tytxSpxbax4qsP2NI+8Uib/PvfG0ff6pmMcUM="
   },
   "korganizer": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/korganizer-25.08.1.tar.xz",
-    "hash": "sha256-t+oI0bTfz4gRJ8tvNN8FX9JhyZhglncwN93RpqDWlZc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/korganizer-25.08.2.tar.xz",
+    "hash": "sha256-kGDTsN99L6BpkaPh6z+q6lYRj7kZ3L4wTFWh3zNNTEU="
   },
   "kosmindoormap": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kosmindoormap-25.08.1.tar.xz",
-    "hash": "sha256-sIRcfkhZH3OaejjM1G5gX5ReDCrwIpi3PRqd2jxQkUY="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kosmindoormap-25.08.2.tar.xz",
+    "hash": "sha256-Oaf0CUc1Kj5EnO+ARfeAqU1a9NleGAD2pjGaZSkoMZs="
   },
   "kpat": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kpat-25.08.1.tar.xz",
-    "hash": "sha256-CWVik+BtgriEmuqf5QtCjwP8xC4VyRvcBaNKsY7SF/4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kpat-25.08.2.tar.xz",
+    "hash": "sha256-esAFdA2SXLEsrCrb/k8YwFLuE/V+C8y5gm7RijH2DZY="
   },
   "kpimtextedit": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kpimtextedit-25.08.1.tar.xz",
-    "hash": "sha256-Dya+lKL9CBUYHbsLy2U3I5vxj1+dHAsnjm+qVPU07JI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kpimtextedit-25.08.2.tar.xz",
+    "hash": "sha256-jZVgQsnSVZoOFpU6OAtD+QdqTAnueYofNcCL2h2lx7E="
   },
   "kpkpass": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kpkpass-25.08.1.tar.xz",
-    "hash": "sha256-514zmBThJCA7tiBetDXSKD/wgosI0TEIv8Zu9FTPp7s="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kpkpass-25.08.2.tar.xz",
+    "hash": "sha256-RZnluLHbBHxHTMTPWiO/fUloCCdCmGJEoTh1q+hjQfM="
   },
   "kpmcore": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kpmcore-25.08.1.tar.xz",
-    "hash": "sha256-L0n8sVDTuqRR5XDCO+z3+lbZGaN9f8UrrF2fprds92A="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kpmcore-25.08.2.tar.xz",
+    "hash": "sha256-OQJDaeAQARGaX+ylwjD39y6ktiX08nZ8SPbjPAepVVU="
   },
   "kpublictransport": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kpublictransport-25.08.1.tar.xz",
-    "hash": "sha256-6zfwgx18W0N+gNSSGqi08E111K4lMTFzA+rmUpY48p8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kpublictransport-25.08.2.tar.xz",
+    "hash": "sha256-st7J5F/WMcjW34HAjUufRwbuPUeBFlQxoEpLTAyMLtM="
   },
   "kqtquickcharts": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kqtquickcharts-25.08.1.tar.xz",
-    "hash": "sha256-MdnO10J/dI1H1JNzVPIE/d1hPOXo701G1T8yIajy8EU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kqtquickcharts-25.08.2.tar.xz",
+    "hash": "sha256-hpkzB8squHs1bX51SuAvSuBJ8ekigMcrzOEoexJmthI="
   },
   "krdc": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/krdc-25.08.1.tar.xz",
-    "hash": "sha256-E00bAYa2EYg619s068rlRQDGdAUOeG9XiJBChFWCdps="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/krdc-25.08.2.tar.xz",
+    "hash": "sha256-4y1lDpMyV1ZuDBuErgz87W3WpN/zOgR5Wk43W/hwXno="
   },
   "krecorder": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/krecorder-25.08.1.tar.xz",
-    "hash": "sha256-rrIvGn22DqK0D75bgOUEpDwqsG9NOa3dh05QiWNcZ/4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/krecorder-25.08.2.tar.xz",
+    "hash": "sha256-BZWm2fMYmGn6sVtu3zyOlAL9oEA1hdXXfKO5zo6yCNE="
   },
   "kreversi": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kreversi-25.08.1.tar.xz",
-    "hash": "sha256-FpUrkXcgbfZAk6dQNyabe1mhc4nWpcpg2IhSDqWk2n4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kreversi-25.08.2.tar.xz",
+    "hash": "sha256-NCj2A/q58mHBwbn5J5ZpB7Pkrx1fuz5002ecbiBiLSk="
   },
   "krfb": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/krfb-25.08.1.tar.xz",
-    "hash": "sha256-Qm/WmrS/R+oOJ1GTysm6VsHy5CGV8hsICSzopZEWFVc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/krfb-25.08.2.tar.xz",
+    "hash": "sha256-iBuKQpM+LVfMGZ1jq59KuQ9WeqX6Kn9JzV4RQ64rKNo="
   },
   "kruler": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kruler-25.08.1.tar.xz",
-    "hash": "sha256-sDY4u4Rklfne0CM20ai3wcRbGOph9fgpnNK6y4o4Kts="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kruler-25.08.2.tar.xz",
+    "hash": "sha256-m/X4uMG0zOER3PHys7I8EJUYcGuglewKAyoeHI7SSCE="
   },
   "ksanecore": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ksanecore-25.08.1.tar.xz",
-    "hash": "sha256-78u9bueXruA8fZYioVDwtO5kX30IVtN5wklesl4Gl8Y="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ksanecore-25.08.2.tar.xz",
+    "hash": "sha256-i62zyKTV1GapIpvEbrH0+woW84IAjmOZkDQT2PoKmLE="
   },
   "kshisen": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kshisen-25.08.1.tar.xz",
-    "hash": "sha256-nkvYNq9agIgPWfeJs36hh4/noTuLbUNQibxRNHlRu2A="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kshisen-25.08.2.tar.xz",
+    "hash": "sha256-pTDUxgJmT8AoSA/M+7zzzjACMWNS2r7SkAJUkRPoGqU="
   },
   "ksirk": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ksirk-25.08.1.tar.xz",
-    "hash": "sha256-BTKYNqaq8nLvRiXSwtI/gvVlsxt3M9/6VyXUBvTwiiw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ksirk-25.08.2.tar.xz",
+    "hash": "sha256-ZxJoE+D01cb91gDyJxsPSJmfm9LQwj0Xpugtrd7VgZ8="
   },
   "ksmtp": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ksmtp-25.08.1.tar.xz",
-    "hash": "sha256-RTKnu4mvQ/eTP0R5tWsp76GPTYJi96S+ghfx7RfOaOs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ksmtp-25.08.2.tar.xz",
+    "hash": "sha256-iF+C0SgxTPThJouZd0bDXExHspJmMkbNjKP7+Eqm2fA="
   },
   "ksnakeduel": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ksnakeduel-25.08.1.tar.xz",
-    "hash": "sha256-wud58sk6X4+PdL4e0d2rTBGOUfAZWrYIAr+Lt4qogfI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ksnakeduel-25.08.2.tar.xz",
+    "hash": "sha256-LyFMQpXR5o+bufyNNaIjVzHPbAmUBBYr82xU1Ugsy1I="
   },
   "kspaceduel": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kspaceduel-25.08.1.tar.xz",
-    "hash": "sha256-weDMFJvYQfu3qEPdcK4g15NJir0fVK51xlQBUuLK5cE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kspaceduel-25.08.2.tar.xz",
+    "hash": "sha256-9vEntOUi6jJ4v3r8WNYmmxSVWMowt8SZ2/sii97d8Ug="
   },
   "ksquares": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ksquares-25.08.1.tar.xz",
-    "hash": "sha256-lb4fRxPv0q7IiWDzgrRHSDeitQQZ5eRnEURw2JwI4OA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ksquares-25.08.2.tar.xz",
+    "hash": "sha256-l1VFaidEq1YNqI10vawKQa7QuDMJCDLyz7LklL2ojdE="
   },
   "ksudoku": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ksudoku-25.08.1.tar.xz",
-    "hash": "sha256-3zyxXXLGKT3wXOlbZ+fEsp6ojZlNKg3wmyYPHqSC820="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ksudoku-25.08.2.tar.xz",
+    "hash": "sha256-PTSj/+mLMgaieN/dz7QQw6pH18s9xLF3oT2/OtQixRc="
   },
   "ksystemlog": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ksystemlog-25.08.1.tar.xz",
-    "hash": "sha256-BNOxnpwgoeqYVMhCwldtVhSpYjVlAWc80fcj7qlugzE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ksystemlog-25.08.2.tar.xz",
+    "hash": "sha256-ou6JXgOweo/vK4iIaWo34nv9ItDZ1vQkj024B0ED7zw="
   },
   "kteatime": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kteatime-25.08.1.tar.xz",
-    "hash": "sha256-7gBWUXC7zlcGJ/4BsSVHhSFmEgs9ZIre1EDtwMS2iHk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kteatime-25.08.2.tar.xz",
+    "hash": "sha256-sk+Wq6kwX/yEqt9BKsj4O5ehPMySTMrfc4srd6Dotjw="
   },
   "ktimer": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ktimer-25.08.1.tar.xz",
-    "hash": "sha256-da6eG+3teVqHRYc1NQ7mQAKsb6OhPnZ4ybrEG5RuH3s="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ktimer-25.08.2.tar.xz",
+    "hash": "sha256-stCkPaE7XECnso9xa/7wTC+hM9Vl1ng8d6dbAv39i68="
   },
   "ktnef": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ktnef-25.08.1.tar.xz",
-    "hash": "sha256-vntY9lnZCgkbpvGvJ4XEtiW9qvg8HdXPnmuP4PGGeA8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ktnef-25.08.2.tar.xz",
+    "hash": "sha256-v+lFg1qWMJSghJJ9xkcO878j3dsbRJC+ZB2pwrAyeMc="
   },
   "ktorrent": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ktorrent-25.08.1.tar.xz",
-    "hash": "sha256-tGjC6la9sO0ql9r1/3280lAHC5UOGFzrtjPYfyHsck8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ktorrent-25.08.2.tar.xz",
+    "hash": "sha256-m6Ku92a7EnBcHNEnHaK2NZpxslo396QxQHti+OsV4r0="
   },
   "ktouch": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ktouch-25.08.1.tar.xz",
-    "hash": "sha256-RT7inEVTE2TSCi/fdkPln8vn5Q5eKsH4icdPlkXbLgk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ktouch-25.08.2.tar.xz",
+    "hash": "sha256-DgY7FX5goroYjH6oWB+zx6J85fqg2nxtZjPknke9p4U="
   },
   "ktrip": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ktrip-25.08.1.tar.xz",
-    "hash": "sha256-NoB9xmds7IYm/XQ7nqyOWOwaT1FH5hLkYcZK/MPyV3s="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ktrip-25.08.2.tar.xz",
+    "hash": "sha256-DwQm3LD8tQa5BakTSzY6X1f9esKzscVNBB5YGYAclX4="
   },
   "ktuberling": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/ktuberling-25.08.1.tar.xz",
-    "hash": "sha256-nJwQkUT9/cNsIOFmMX55/qsrEs+84ZVXQspQilGaHSs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/ktuberling-25.08.2.tar.xz",
+    "hash": "sha256-54aMMBo2G8NG5wxpJUnYdFJFmU7ZNAl5CB9BvwtpLlE="
   },
   "kturtle": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kturtle-25.08.1.tar.xz",
-    "hash": "sha256-0w+Kcrd9fK8Q6YbKG3lBFBZogcVBwjt/aoepY6RkW94="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kturtle-25.08.2.tar.xz",
+    "hash": "sha256-Ye/bDT78I8F8YlcSeNLc6LEANOMg/aKdTn9pmzN4u9k="
   },
   "kubrick": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kubrick-25.08.1.tar.xz",
-    "hash": "sha256-271VIZuTzw0EFUQ3RqKHuz7DKwxF2pY7edDmszWdM4E="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kubrick-25.08.2.tar.xz",
+    "hash": "sha256-SmMwjK7l9kxcpFe2vKi/8wnu5d8/MLoJ2hNqGNBNhUY="
   },
   "kunifiedpush": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kunifiedpush-25.08.1.tar.xz",
-    "hash": "sha256-P74BhzZDlXVEy0EVuQ2brf6ucCd0dlh/Nnvb7sWao9c="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kunifiedpush-25.08.2.tar.xz",
+    "hash": "sha256-KlxqGjB0dMqVAreaZf0c9GYhguCDGkfQOLBkDCBXiDI="
   },
   "kwalletmanager": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kwalletmanager-25.08.1.tar.xz",
-    "hash": "sha256-zVLidGqrxSqp55GMaieItPJ3exoZR5sK+TZNT3FKhwQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kwalletmanager-25.08.2.tar.xz",
+    "hash": "sha256-uqll+OnUbp5MKwzPqxn0KvAVaDJGNkrbstYzSffW+3I="
   },
   "kwave": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kwave-25.08.1.tar.xz",
-    "hash": "sha256-K/ruibKs+y0ZEptcG9j69+HFOh4HEXkl9xHV7IcTfLE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kwave-25.08.2.tar.xz",
+    "hash": "sha256-4A4alB1WAj1QPt7G0nRozvLcF5T3IQKACiRJ3U8Mlwo="
   },
   "kweather": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kweather-25.08.1.tar.xz",
-    "hash": "sha256-i3thgAQ0XFByrUc/zhWZi7HemHJ9xKgQGi1k12UNlao="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kweather-25.08.2.tar.xz",
+    "hash": "sha256-aB1RpiWotF09h+QnYZpeGMteME6Ky/esKHcH2Rtyw+s="
   },
   "kweathercore": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kweathercore-25.08.1.tar.xz",
-    "hash": "sha256-glk7w8Cga7XKbgd/8IQ9rF4luxM6U2fCSCpIph7Qgoc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kweathercore-25.08.2.tar.xz",
+    "hash": "sha256-DRSR2AEa6T1iku6bjie5YTiVM7K+/cVIIZ9fQtHsDRU="
   },
   "kwordquiz": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/kwordquiz-25.08.1.tar.xz",
-    "hash": "sha256-tBDu0XPqN6PcM8Uik/5fzG4q8vYxhfkPOZJDPxlbDoI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/kwordquiz-25.08.2.tar.xz",
+    "hash": "sha256-vvWWexyIiySBx36rX1HxBiOEvIYiirtBmF9TnoUl0j8="
   },
   "libgravatar": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libgravatar-25.08.1.tar.xz",
-    "hash": "sha256-LsrbjKcnRxMSu0bd4KlglUxuNQH6YJ/5YnT52xFwYaM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libgravatar-25.08.2.tar.xz",
+    "hash": "sha256-K9uwLdAQIwdbkDJBFCTUFazYsiolpKLgSs51khJrweY="
   },
   "libkcddb": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkcddb-25.08.1.tar.xz",
-    "hash": "sha256-cELk0IzlOoMOtpR6XC98mqXpxgwWNzHaFJ3z6CwzjW8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkcddb-25.08.2.tar.xz",
+    "hash": "sha256-lgI1UJaRwh39juHFSTru5YWRK98YBqa0tZuPafmVqnE="
   },
   "libkcompactdisc": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkcompactdisc-25.08.1.tar.xz",
-    "hash": "sha256-zrn0VzIQbf/ynU9RDGY7eBHDLkUG4ks7xkoP53zZKBw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkcompactdisc-25.08.2.tar.xz",
+    "hash": "sha256-dq+OIjKMN5hFpLxS1csdH2Bllz8stTGDUwK8pSjMZyg="
   },
   "libkdcraw": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkdcraw-25.08.1.tar.xz",
-    "hash": "sha256-tfESztU6drFBS9kEt6x8jZt0NZLiWmxExC3W33sP64E="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkdcraw-25.08.2.tar.xz",
+    "hash": "sha256-CuQpKsI3YpMXGSUubaHgRDkNTwuJtOaBsSuH5q9EnSA="
   },
   "libkdegames": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkdegames-25.08.1.tar.xz",
-    "hash": "sha256-VCsvlRxQkcUVfMDy9TuuYa/EeyERXfdEFpW4L6cl6Do="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkdegames-25.08.2.tar.xz",
+    "hash": "sha256-Q/PP34LkbAdkrHeb/L48eHKOyfiA5x/PWH+zwFGV9Oc="
   },
   "libkdepim": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkdepim-25.08.1.tar.xz",
-    "hash": "sha256-xUikomzrXAnVGrUlgjiyAThXaAVIA9PxNyOIQ42sIIk="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkdepim-25.08.2.tar.xz",
+    "hash": "sha256-k2tPCnF3aFQttGnj1Z/x5FB1XSTaNBWaPQFtu6JcvSg="
   },
   "libkeduvocdocument": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkeduvocdocument-25.08.1.tar.xz",
-    "hash": "sha256-+DRaivVM6Od4EHURzPNp4S8v2+ySOPg0B/Z8B1ehZ4k="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkeduvocdocument-25.08.2.tar.xz",
+    "hash": "sha256-1lHduat2IaOR2pW8YvnR1zVOIcbaVius51z20lJcCt4="
   },
   "libkexiv2": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkexiv2-25.08.1.tar.xz",
-    "hash": "sha256-lQs50UK9/c80w5nsk2+5kw7sS4YiPX7hfBAxNZd0a4o="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkexiv2-25.08.2.tar.xz",
+    "hash": "sha256-G4rqeHNmYq8X1q4DkTRZM3VPmM/8oVNSBIE+sn7/YiI="
   },
   "libkgapi": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkgapi-25.08.1.tar.xz",
-    "hash": "sha256-WpP17NRihTFAcXIrBF8XH4CzpeYNH+cOcOW35JeB5sM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkgapi-25.08.2.tar.xz",
+    "hash": "sha256-hQrGcoBVEPy7aKg4SiEsOMP/7COOWIebxVt0keLpAac="
   },
   "libkleo": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkleo-25.08.1.tar.xz",
-    "hash": "sha256-apor72WaQpTGEUrCMA/GLcXi0bSOsp7y6tm+WZl9i68="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkleo-25.08.2.tar.xz",
+    "hash": "sha256-vGuWNkTUx8AAAtoN8UPIze2k0/EusUCbZyEvq93g17g="
   },
   "libkmahjongg": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkmahjongg-25.08.1.tar.xz",
-    "hash": "sha256-jXMbcT+iXlpE2J+MMoqv5EcPAfdDlHB/ZcoWS/rLnCo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkmahjongg-25.08.2.tar.xz",
+    "hash": "sha256-yZl1Nl3DRkvO16RnBW3KQ9XxdHAXgz0/Vq0RXKGoBww="
   },
   "libkomparediff2": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libkomparediff2-25.08.1.tar.xz",
-    "hash": "sha256-14DaCGfA4hI/9NQBp7MOB72bMVkYKglJp9SXbX0ki0k="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libkomparediff2-25.08.2.tar.xz",
+    "hash": "sha256-TVM+fXS+K2EnvZBvpNff4ejrRZ6QhnfmQS6L0LShwac="
   },
   "libksane": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libksane-25.08.1.tar.xz",
-    "hash": "sha256-rUAk47taLpdcSJRdglyJ43+U9/79QLDbU8DV1i39zHo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libksane-25.08.2.tar.xz",
+    "hash": "sha256-2mtzd2CfB4lgB9sF4zIykbsW/NLWzZwsG1jg+Zn/ujM="
   },
   "libksieve": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libksieve-25.08.1.tar.xz",
-    "hash": "sha256-usfJTWiYpujPIirgMTqttbzU7PvZo+wSEKamaaUxNFo="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libksieve-25.08.2.tar.xz",
+    "hash": "sha256-nw7m3ljGe4FYhz6X6GmUojjLYrkeW5HQK0BB6WbOJHg="
   },
   "libktorrent": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/libktorrent-25.08.1.tar.xz",
-    "hash": "sha256-heMVChABgPpSZ/VfB0DatkTcc1z9gPdB0pi/vnisFgI="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/libktorrent-25.08.2.tar.xz",
+    "hash": "sha256-RdgIjGzXU3iDZn4Ry/6Tf5ZMvYBw196l05vZOhG1WDY="
   },
   "lokalize": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/lokalize-25.08.1.tar.xz",
-    "hash": "sha256-0QNM7MD1tvuOhp7Mm56G/ZK1XWstKn3fAYYUkmhPMTc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/lokalize-25.08.2.tar.xz",
+    "hash": "sha256-DjrFQUgDyJAe9KSOivqT4qWHNtX9OxTFEdbZ0gGNMNo="
   },
   "lskat": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/lskat-25.08.1.tar.xz",
-    "hash": "sha256-wR3/DtyM38QB5pJSoga5wzQb0+neO1PvwPQ0PD05TNg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/lskat-25.08.2.tar.xz",
+    "hash": "sha256-8qz6IhIZWoZj+btqE1H9RTeQ9er+dOm0VnHrYfI8IoA="
   },
   "mailcommon": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/mailcommon-25.08.1.tar.xz",
-    "hash": "sha256-Anuv9yEG5C1jVE8yP0WGnsS2rpnnoLAOMNoLwiH3cwU="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/mailcommon-25.08.2.tar.xz",
+    "hash": "sha256-6miyUOO6PjsiwhvEDOTtQBUC0eWejtz3DFsfydSzTcc="
   },
   "mailimporter": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/mailimporter-25.08.1.tar.xz",
-    "hash": "sha256-MEvckVW7dKrOyjy3lgi2uA0UlICWgwVWRa2VcOqNt8w="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/mailimporter-25.08.2.tar.xz",
+    "hash": "sha256-z++flxJoJFGItEFfjn0boPfvqPmSXHpNsIhzZ/IPuEg="
   },
   "marble": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/marble-25.08.1.tar.xz",
-    "hash": "sha256-GM0cIhzluRbBDYKM4IQhnBXigGo3b1P5lw+2aC1y9Rs="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/marble-25.08.2.tar.xz",
+    "hash": "sha256-ZV1wp2j/xn1dPy2CAAXepX/5r10Jg346urz/Evy3df8="
   },
   "markdownpart": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/markdownpart-25.08.1.tar.xz",
-    "hash": "sha256-qmJCqvrfOYkwY4CuMvEy4g21Wkh9jjdR7Gz65QXjssQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/markdownpart-25.08.2.tar.xz",
+    "hash": "sha256-8I1iQ2m+EP2VY6Ofatb88gDgmfD4Ov45AKhPeE7k50I="
   },
   "massif-visualizer": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/massif-visualizer-25.08.1.tar.xz",
-    "hash": "sha256-qej9aulBvF8vVcq2TVjiIp3d/xzkEprKvDgvF19VfZA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/massif-visualizer-25.08.2.tar.xz",
+    "hash": "sha256-88nqICyX5ajDQ1pc0op5blDT9Fo7GNzJXwWQy8uSmhQ="
   },
   "mbox-importer": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/mbox-importer-25.08.1.tar.xz",
-    "hash": "sha256-LoGGStr2foGAzOhZIAdwyPMGO5VBox9KgYBNPdDUJ2E="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/mbox-importer-25.08.2.tar.xz",
+    "hash": "sha256-J58Kp9PpK8qtVym/UP728LQ9WOMhwoJ96y/Lnm9vz2A="
   },
   "merkuro": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/merkuro-25.08.1.tar.xz",
-    "hash": "sha256-gnxGG/78zp38P3rZ/fo0BxDIvP9asL1w38vk5yY2o8w="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/merkuro-25.08.2.tar.xz",
+    "hash": "sha256-6n6ZhJO8a0bnNyMXO1882rOclclcrpA8sXz+KoeOs0U="
   },
   "messagelib": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/messagelib-25.08.1.tar.xz",
-    "hash": "sha256-mf6JMo4hR7PIFFJ+ujhRpDPmp3mDhNDkJGm2ge2t2Os="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/messagelib-25.08.2.tar.xz",
+    "hash": "sha256-RkVrc9bN0QxdHduP5T/A/2HhzjjJXC/CEpnb6eSmR+4="
   },
   "mimetreeparser": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/mimetreeparser-25.08.1.tar.xz",
-    "hash": "sha256-C36Y4cX3EJzq5LHLTd/rD10Ag4fj51YqAg+hS6MTZaQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/mimetreeparser-25.08.2.tar.xz",
+    "hash": "sha256-+jLUHCaEdMDkUk9WXEgyXl0dkIJ5bdZ2CKm+pRRr7bI="
   },
   "minuet": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/minuet-25.08.1.tar.xz",
-    "hash": "sha256-TV0Q8eWMOP39FeRK5MFkXEVAsRBU6TvwOHAh2GQ9/xM="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/minuet-25.08.2.tar.xz",
+    "hash": "sha256-qV49m/Of++FJ5vy5pk5Cv1+7V/FyPriSGKDlaoB0iEo="
   },
   "neochat": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/neochat-25.08.1.tar.xz",
-    "hash": "sha256-mtddJ5t/KFOOgaHsJdG7hnxECcRjbZ0/rL/tIZ716bY="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/neochat-25.08.2.tar.xz",
+    "hash": "sha256-VDkkfJtnT2/U9yQOlJitwhlyxvw1BCrrs0K8/K84Q/U="
   },
   "okular": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/okular-25.08.1.tar.xz",
-    "hash": "sha256-Z75CocPP2IecNx++gvUBsaJwnudN0Iy9IlPUjCdj7Qg="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/okular-25.08.2.tar.xz",
+    "hash": "sha256-3kAc00N21nihajYUc1FIRPeIALOY47Dba96FoJ5jU5I="
   },
   "palapeli": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/palapeli-25.08.1.tar.xz",
-    "hash": "sha256-VHjAEFY6MfzDRYGEuIh2ud8VxegyFswWk0yz+u433O4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/palapeli-25.08.2.tar.xz",
+    "hash": "sha256-EF2bCUncy3yN8hbvoyMgHlfLKfoY70sE5kjC6yZn1zk="
   },
   "parley": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/parley-25.08.1.tar.xz",
-    "hash": "sha256-a4Z5tGMINFbc8iddLCqz3puAFyoCnfUGBZT6PJkRSQA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/parley-25.08.2.tar.xz",
+    "hash": "sha256-WUmrWVoRgeYYheHfCkOIzpq5FrRh6a55w+cCjFIxjhQ="
   },
   "partitionmanager": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/partitionmanager-25.08.1.tar.xz",
-    "hash": "sha256-G++TeKP4bQwdpU9ELoWg3RyaJDetQYt5aBLcyZMtp5A="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/partitionmanager-25.08.2.tar.xz",
+    "hash": "sha256-gRfiToA45dMk7pNCnxeslklg40aFTCYut4MNhWrZBHs="
   },
   "picmi": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/picmi-25.08.1.tar.xz",
-    "hash": "sha256-tMdUn2bQodgYiLL4yXV0pA/quc+3MHI1dvw3X2qqL04="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/picmi-25.08.2.tar.xz",
+    "hash": "sha256-GIqd3LbO/COPRpafbTQiHOLXUJVb2oFynhsBITY+sh8="
   },
   "pim-data-exporter": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/pim-data-exporter-25.08.1.tar.xz",
-    "hash": "sha256-m06yDaWXEy5xDpviihVVk1zrshOr5tVmvISN/2ED/DQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/pim-data-exporter-25.08.2.tar.xz",
+    "hash": "sha256-m45H9SxFMmLJOaT6pKP4zEmd2RgFZMBHdRtsWp3wTyc="
   },
   "pim-sieve-editor": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/pim-sieve-editor-25.08.1.tar.xz",
-    "hash": "sha256-FGITFU+PkXX6Gx0GQqv9kaYuAFkL2hckbj67oaPYBvA="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/pim-sieve-editor-25.08.2.tar.xz",
+    "hash": "sha256-+6zJfq56Br9N8Rqc3rvJ+lainoz8zABylY6OJKN0YnU="
   },
   "pimcommon": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/pimcommon-25.08.1.tar.xz",
-    "hash": "sha256-SBdshLbtmvzOODUQuxfGnqY1DCiTE269lqKNWf1zkUE="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/pimcommon-25.08.2.tar.xz",
+    "hash": "sha256-3jQUmUBvMX2v6fo+XutgC70Oxp804o6OC7j/2r6OlQs="
   },
   "plasmatube": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/plasmatube-25.08.1.tar.xz",
-    "hash": "sha256-2qxhzninEJbImXHao+5LFoZhsKvFwubYksMANnEADS8="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/plasmatube-25.08.2.tar.xz",
+    "hash": "sha256-TE8PZNcu4YvsAzNvs5G9uX54AKKqgLcZXmjnsNYlAlQ="
   },
   "poxml": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/poxml-25.08.1.tar.xz",
-    "hash": "sha256-TT5f9vywvxcEFurv+blT/fqZqbruMhESSFs9+q0u7is="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/poxml-25.08.2.tar.xz",
+    "hash": "sha256-tCJsUSeByP5roUMZHzS0lUeuXysB1ISBqrqYQpi3ftU="
   },
   "qmlkonsole": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/qmlkonsole-25.08.1.tar.xz",
-    "hash": "sha256-DlCUmKm3bERYc2vSYND2ubTARhMIMT9JhkGC4JcJE/Y="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/qmlkonsole-25.08.2.tar.xz",
+    "hash": "sha256-vskxw9ASMG/BaH8BBjF+jrnl+d9TeLUGiJVYmqyGjbI="
   },
   "qrca": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/qrca-25.08.1.tar.xz",
-    "hash": "sha256-qm5N/M6oN0b4J1Ch8n47LtjjXtrTGBJX7k6G4uCqu9Y="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/qrca-25.08.2.tar.xz",
+    "hash": "sha256-A2VLarfZSiSj9ysHaUwpHHjpguo49WNY1aSJ4dwuFwU="
   },
   "rocs": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/rocs-25.08.1.tar.xz",
-    "hash": "sha256-7LnnAy6oNg+t6NvvDmLAYmHSwo/niDzo+ioL8tmZKoc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/rocs-25.08.2.tar.xz",
+    "hash": "sha256-BL+zxhB4ZTvHiZTSNiK6Qt08sDUJoMIhhXg5UfH6blU="
   },
   "signon-kwallet-extension": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/signon-kwallet-extension-25.08.1.tar.xz",
-    "hash": "sha256-exNtJx8A09Q+ZKDYRQhjwPEYOptFBAd6pj2n9gmeKi0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/signon-kwallet-extension-25.08.2.tar.xz",
+    "hash": "sha256-amAuEs3fuSZqOLVID6yo5LeJkrhASqLIspsGl5qm51w="
   },
   "skanlite": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/skanlite-25.08.1.tar.xz",
-    "hash": "sha256-i+zjny1+q0+fuK6u771jDCrnziW7a2P6j08V0j39nGw="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/skanlite-25.08.2.tar.xz",
+    "hash": "sha256-YIJ16zKwEcfdNAARieNLADr+iblM3d8Uq5m4Dw2ICKg="
   },
   "skanpage": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/skanpage-25.08.1.tar.xz",
-    "hash": "sha256-UTEiHG/kitN2N5WM6/byZ2MZY843furmC7Zb+Ykfu6A="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/skanpage-25.08.2.tar.xz",
+    "hash": "sha256-G93TK6+yj1zKatkBBFUrdCmnxN1DBI7IH7PPU/LyBHk="
   },
   "skladnik": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/skladnik-25.08.1.tar.xz",
-    "hash": "sha256-+yDvorhnpC01V14HWKvLuCFFFBIJKsU6FKhSnohmEl0="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/skladnik-25.08.2.tar.xz",
+    "hash": "sha256-AmxD4/iLvoz6Ue9wOHlbWwclocI0RAymqoqyBKrFJ6c="
   },
   "step": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/step-25.08.1.tar.xz",
-    "hash": "sha256-1a6MJXGPamR1ViEPLUBV3hzNNC07lI8U+eLuJ6tIsVQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/step-25.08.2.tar.xz",
+    "hash": "sha256-wA0k//FkXrJJamFejkc2VE7jX9OMwbhLc15aJRrILDM="
   },
   "svgpart": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/svgpart-25.08.1.tar.xz",
-    "hash": "sha256-K+YHbaJHd2aWWcKt9cy7WN4OfpFwi827T1z7TfhUh6c="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/svgpart-25.08.2.tar.xz",
+    "hash": "sha256-T8+uQ8Q/RfnUS2VSM550FI8sXAd6jUh9H/9Oo+9tvKY="
   },
   "sweeper": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/sweeper-25.08.1.tar.xz",
-    "hash": "sha256-DiH8JwM2++LWtlNb98ZxOXUDRSZjYbmXQBpUgI88BPc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/sweeper-25.08.2.tar.xz",
+    "hash": "sha256-4KCSw/g0cVCHo4knw8J/Thz/xZYkBNjj/vacO6bto60="
   },
   "telly-skout": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/telly-skout-25.08.1.tar.xz",
-    "hash": "sha256-75AgfeMA8FNnkFmZZ2b00A2M212vU/tbGtKgX9UbAl4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/telly-skout-25.08.2.tar.xz",
+    "hash": "sha256-nf76OvOoHAUrpFlTlKKgnKb/MYYCL8oBeqj4ATwFQMA="
   },
   "tokodon": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/tokodon-25.08.1.tar.xz",
-    "hash": "sha256-Gp+fG9Lgq9nS+2l5DzNqXX2ZcTrC0Fm1vvGdl7ZCp0A="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/tokodon-25.08.2.tar.xz",
+    "hash": "sha256-8yYWdcDGq0IbSwGk/1WesUw+40xsxx5uoj77EQY7ojQ="
   },
   "umbrello": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/umbrello-25.08.1.tar.xz",
-    "hash": "sha256-7RoEU6/PbU3qtw/4ZPSCSKIlOjZcFlq6WLA4rEr2IQQ="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/umbrello-25.08.2.tar.xz",
+    "hash": "sha256-7BQbgzSFFKXxRZbtV9Kt5J9ze07a/Y6G8Cv1FU55TH4="
   },
   "yakuake": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/yakuake-25.08.1.tar.xz",
-    "hash": "sha256-qn3/qFujPshTRFOMZwzQP5z0oL9akCXQPL5Y4f9rVS4="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/yakuake-25.08.2.tar.xz",
+    "hash": "sha256-cL7+ptmgaPbc67q/HrBYR4+dAEgDHdT4DPjcCH8MRRw="
   },
   "zanshin": {
-    "version": "25.08.1",
-    "url": "mirror://kde/stable/release-service/25.08.1/src/zanshin-25.08.1.tar.xz",
-    "hash": "sha256-kxyH9Ep8qW68JN+SLCILbmSwo3QZWSfqjtIoSNarzrc="
+    "version": "25.08.2",
+    "url": "mirror://kde/stable/release-service/25.08.2/src/zanshin-25.08.2.tar.xz",
+    "hash": "sha256-S5Ind8wxaE/NsKD3+seQ8g7k3iKSe8GQn/7TpCqpE5A="
   }
 }
\ No newline at end of file
