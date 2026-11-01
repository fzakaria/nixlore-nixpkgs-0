From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] electron-chromedriver_44: 44.10.1 -> 44.10.2
Date: Sun, 01 Nov 2026 20:43:59 +0000
Message-ID: <581928.patch.023a8845b563@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/023a8845b5638716669272f22fc27767e305e875
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.10.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.10.1...v44.10.2
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 8d189f1f7c46..01984a8d14c3 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "40364a784c185c3a574dae04788b7ff86c1ecc8cdbd256c1960cc98889841948",
-            "aarch64-linux": "26533e5751b8d2284128f3fb1b450083d9affd214ffff7c35cac2cbbfde1a9be",
-            "headers": "01giz7ha44qa3c52yx04rn31hr28lpiv20j14rl2jkjx64rzkhmf",
-            "x86_64-linux": "5d0a6d00ef4b8abbe10c3325cef7669847fdf3816d8b2d58912eb4e7634a1c21"
+            "aarch64-darwin": "7567ec090a90b8e3eb5766c13243c92211792ebb5f70ad29d3277736c7f06326",
+            "aarch64-linux": "9500d2a8cfcfe0f7a4a80e0c6c99690652488f737daf34f0b7ef0c72002831c2",
+            "headers": "07nhjq46jq4xrgwcq9yl8xcijp2swp3vzml74ryhlz9kcvnjmm8v",
+            "x86_64-linux": "f230f6c64d2a4f4f018386c0ef0180bcbf7f30baf2cb509e6620db4759f6d353"
         },
-        "version": "44.10.1"
+        "version": "44.10.2"
     },
     "45": {
         "hashes": {
