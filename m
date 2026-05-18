From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] electron_40-bin: 40.9.2 -> 40.9.3
Date: Mon, 18 May 2026 14:15:25 +0000
Message-ID: <521597.patch.a46e5dbc6f5a@nixpkgs.nixlore.dev>
In-Reply-To: <521597@nixpkgs.nixlore.dev>
References: <521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521597/commits/a46e5dbc6f5a115a61a85e59b4c396f96efb1d12
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v40.9.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v40.9.2...v40.9.3

(cherry picked from commit 29fa57a6e3c253b91ca7c3c3fa3ff1e5f0a27020)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index e26ff9735b5c..e1cfd59a326f 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -34,14 +34,14 @@
     },
     "40": {
         "hashes": {
-            "aarch64-darwin": "70cc74c3c16f1d8536ed7095bac4eefadfa0ef27d2632507c0f7e3c137ed9ed7",
-            "aarch64-linux": "b732c89edcc45bd5d32135e0309f42dc76c0753501e002550e9459323f473634",
-            "armv7l-linux": "fc1f7800d1318578a0dabaa14485e8af915c34d94144c248f9d91e0f5b76dca5",
-            "headers": "0j9mqglwcp1rgcwm33qhlb4bydfjmy1si5f9z42kh7y6diz3361p",
-            "x86_64-darwin": "e5fcf17b02e1ce362ef60984ecc65f029766322d4adff6ee8c51d7331b6eedf0",
-            "x86_64-linux": "cfe272fedfd4f164be45f7c8c12736220a98b60bb888fa51fb830031118ee6e8"
+            "aarch64-darwin": "e83a97b7c7017ec36e9e19f5b20430769e89e701c2b337da2685c13854fe70f3",
+            "aarch64-linux": "5b73273177e96ebd6005b7020f84c085c4a531b1701db03c1963b2ac2c1ea551",
+            "armv7l-linux": "9bcf8d1efd4f5d1dc2188a2d5c614c74322ede5efa8cf65ed387764d9109d26c",
+            "headers": "0133jya39pg40s3x4r3ijyvx2lyvbkp70bfi49zpiwlqvna628i4",
+            "x86_64-darwin": "b75319477edba3ce5161f18cc5283bc28096c2359bc47bc87ad5d365ea097fd5",
+            "x86_64-linux": "2b5e33327bd5e180b3c1c0ec429fa06769ee96c0f956a35471b9409b51f45ada"
         },
-        "version": "40.9.2"
+        "version": "40.9.3"
     },
     "41": {
         "hashes": {
