From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] electron-chromedriver_43: 43.8.9 -> 43.8.10
Date: Thu, 12 Nov 2026 11:36:45 +0000
Message-ID: <587148.patch.209a8820332b@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/209a8820332bce3ff44205ed3cac956903296e03
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.9...v43.8.10
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index cee7a474e125..f4288025fd92 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "eda574fc543584c6d50a547516b11c749ddcfb795baf75838ec1a8ad402b2bdf",
-            "aarch64-linux": "d95b1c7638f975816bcfbfa6b5c1e03404f27cfe57b55d1eb29123d4a5b27c8d",
-            "armv7l-linux": "c5cffbe51a1b80f1c34a4b690a7fec7539dc749bd19886bf397ffdf37e61f5c3",
+            "aarch64-darwin": "ac95e0d8d86f5a98b362abc17dc1a9b37d39e11d1772bb21ec9fc2b5641601ab",
+            "aarch64-linux": "fa8dcf2e6d54cb3926215862946842c2688ddfa7231792e90462235c72dfc6eb",
+            "armv7l-linux": "f93419a9ceb593e9be236510ccdcf2c92e488fa17785445d2cc60db98523a470",
             "headers": "0m4gw17aspgqls6b62421s5wsmq2h88rgh4dxs2zvzygqdk3j2p9",
-            "x86_64-linux": "b8896a16f324f0c373e6c6ae6a3abe17bba52ad3ca81b95824c5fd09c9f19478"
+            "x86_64-linux": "25813d870eb621472985af40c131ae1cef66e103795e3f4e948942d27014b1d5"
         },
-        "version": "43.8.9"
+        "version": "43.8.10"
     },
     "44": {
         "hashes": {
