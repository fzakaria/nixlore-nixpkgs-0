From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] electron-chromedriver_44: 44.11.2 -> 44.11.3
Date: Thu, 12 Nov 2026 11:36:47 +0000
Message-ID: <587148.patch.c6c59f6bc2f2@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/c6c59f6bc2f22b9aa504dbdfd45ead272959c9ee
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.2...v44.11.3
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index f4288025fd92..581d409d8138 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "0d577c9df19022cb6a791aa1fac2e77dc32ad9ec7821273ff3ddfbcf2bdc47ce",
-            "aarch64-linux": "19c61257682723ccff436550f451e3299c995c38bc62088205df119ddc77c463",
-            "headers": "168mighy1izc083l1gbn7piymqa8y051v9i0hi24ks9fm489yiwq",
-            "x86_64-linux": "205a13efc52d5ecc5b42e1d3b19905f2819675e502475d6dc64ef69c61efbaac"
+            "aarch64-darwin": "4c199f5686c4a6801c0784fb91e555c5fef4895b26c91ed7cf348fa69c79da59",
+            "aarch64-linux": "ed1b828a8db3e0df2b8c40fb418645ed4a8bcdf09a7f6dcc1eb30e83fea23ca4",
+            "headers": "150js08hvdrix30ya7my8wv0vi5zr71vf96h2kzfy9dbwk58f29i",
+            "x86_64-linux": "c9ca047711246e70727084f875b609c76ee8a7b6a9f8bab660cb749d48f9c261"
         },
-        "version": "44.11.2"
+        "version": "44.11.3"
     },
     "45": {
         "hashes": {
