From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] electron-chromedriver_44: 44.10.2 -> 44.11.2
Date: Thu, 12 Nov 2026 11:36:38 +0000
Message-ID: <587148.patch.215f5258bb69@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/215f5258bb69bc0f3836408795000679859e94d0
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.10.2...v44.11.2
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index c8279036fd4e..b900caf5ef6e 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "7567ec090a90b8e3eb5766c13243c92211792ebb5f70ad29d3277736c7f06326",
-            "aarch64-linux": "9500d2a8cfcfe0f7a4a80e0c6c99690652488f737daf34f0b7ef0c72002831c2",
-            "headers": "07nhjq46jq4xrgwcq9yl8xcijp2swp3vzml74ryhlz9kcvnjmm8v",
-            "x86_64-linux": "f230f6c64d2a4f4f018386c0ef0180bcbf7f30baf2cb509e6620db4759f6d353"
+            "aarch64-darwin": "0d577c9df19022cb6a791aa1fac2e77dc32ad9ec7821273ff3ddfbcf2bdc47ce",
+            "aarch64-linux": "19c61257682723ccff436550f451e3299c995c38bc62088205df119ddc77c463",
+            "headers": "168mighy1izc083l1gbn7piymqa8y051v9i0hi24ks9fm489yiwq",
+            "x86_64-linux": "205a13efc52d5ecc5b42e1d3b19905f2819675e502475d6dc64ef69c61efbaac"
         },
-        "version": "44.10.2"
+        "version": "44.11.2"
     },
     "45": {
         "hashes": {
