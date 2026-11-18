From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] electron-chromedriver_44: 44.11.3 -> 44.11.4
Date: Wed, 18 Nov 2026 09:36:12 +0000
Message-ID: <589849.patch.85bfe3321f09@nixpkgs.nixlore.dev>
In-Reply-To: <589849@nixpkgs.nixlore.dev>
References: <589849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589849/commits/85bfe3321f092a93e804276c0195f4829fe60114
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.3...v44.11.4
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 2bd01de60675..dd47faa363c9 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "4c199f5686c4a6801c0784fb91e555c5fef4895b26c91ed7cf348fa69c79da59",
-            "aarch64-linux": "ed1b828a8db3e0df2b8c40fb418645ed4a8bcdf09a7f6dcc1eb30e83fea23ca4",
-            "headers": "150js08hvdrix30ya7my8wv0vi5zr71vf96h2kzfy9dbwk58f29i",
-            "x86_64-linux": "c9ca047711246e70727084f875b609c76ee8a7b6a9f8bab660cb749d48f9c261"
+            "aarch64-darwin": "48d9986b85fb254a4b8aa0055c96205774fb4a3e47ca25b24577c5373b0cec68",
+            "aarch64-linux": "2659231ed75c64b67e6b37b17098d058cae807ac8cddde36eb91492123f29325",
+            "headers": "1p19zjz2akqj8wk8jwz3vh7ll0rszvlx1n2srjznxyfkqjybm9c1",
+            "x86_64-linux": "ad945dd76f52101074e5e18a18c367fa63075b0e50d461ad300564f21fe5c9f2"
         },
-        "version": "44.11.3"
+        "version": "44.11.4"
     },
     "45": {
         "hashes": {
