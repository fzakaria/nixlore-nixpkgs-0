From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] electron-chromedriver_43: 43.7.9 -> 43.7.11
Date: Fri, 09 Oct 2026 08:28:22 +0000
Message-ID: <572052.patch.80d1a6f0ec94@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/80d1a6f0ec945bc8440e38392064560adce6171d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.9...v43.7.11
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index fe94e14cad36..82153bb3e7a4 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -56,14 +56,14 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "c05c641d1b675a5790d258ba01fbc29f80701955bba7c0f5e076c242c646ea22",
-            "aarch64-linux": "5c9de46e88fb6e25751771d26575b47ed98ca2abca93f5a17ee49a58de45bb63",
-            "armv7l-linux": "f2629a03f06df09a0aa95721ad6565c3ed511df620e7ea9ac35419410785f776",
-            "headers": "08ar87ji8p8a97cq43bg1bv00330vd41vm23c4i4c8jkskzk3ifs",
-            "x86_64-darwin": "4a9de725c5cce1f59d14ac5b62921e27dd5e7d3ce153bffb73007d146a240632",
-            "x86_64-linux": "d8fec0883c0f66fd105326788411becc63cc3fd10311c0041ebe8e963e0a3e66"
+            "aarch64-darwin": "0f4e43230f281c9518938f884dca652dfcd850b5c0950faccba83df46ec5c7bf",
+            "aarch64-linux": "c69df6e8fbb8fd545d96a33d47aec4087c01b57553cf9b08f42deac2abbd12e6",
+            "armv7l-linux": "6f05b0693ba85ecd7910bbdc9e912dbdb6c4b4b060cf0ad0ecd8b7abd560f168",
+            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
+            "x86_64-darwin": "b9f1023e45702e75681cdeff77af88f0c738ae8fe70bdeea2eecdb5a294ed091",
+            "x86_64-linux": "2155508082d3749e924d83b649f46630c26268da0a87ed24996728d63c6646f5"
         },
-        "version": "43.7.9"
+        "version": "43.7.11"
     },
     "44": {
         "hashes": {
