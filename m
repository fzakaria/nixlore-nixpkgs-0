From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] electron_43-bin: 43.8.10 -> 43.8.11
Date: Wed, 18 Nov 2026 14:44:37 +0000
Message-ID: <589942.patch.de9bc901c28a@nixpkgs.nixlore.dev>
In-Reply-To: <589942@nixpkgs.nixlore.dev>
References: <589942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589942/commits/de9bc901c28a2a6ca797c2c4ca2df7ec7cee603f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.10...v43.8.11
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 6bc136de8784..5b21f8a66fa8 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "4e63242d2e5e08b6cfc203304c6f62c561eea574cb4065a626d488b38bff78f7",
-            "aarch64-linux": "05db6b6a7005dff85c9324abb0d860f7fe6ffcdc372d194c4b53d1ffce56df04",
-            "armv7l-linux": "536bada8be5a9c5426a8c195d27ff212901a36fe08dc70a61bd2a8344cf27d33",
-            "headers": "0m4gw17aspgqls6b62421s5wsmq2h88rgh4dxs2zvzygqdk3j2p9",
-            "x86_64-linux": "657998e8d675aefd16f624b4771e7b9e8f6de34d6c11abfc9cf90d55894adc53"
+            "aarch64-darwin": "127730670ab7f22e5728721804e06401a74657e09626dbbd29eff5b314a789f6",
+            "aarch64-linux": "9293a0a8458e1bc9fe50b4e0ccd0edc780ead1818aca7d0080871f2e9b78bff7",
+            "armv7l-linux": "55e059a829c7c94020099886e7f7a428711984275ce269c2e0a7693c4f2a7359",
+            "headers": "0l9b3mbr75y5vk6sr6czir26qz3vh2avrhjhmqxqrwfbifvvd16a",
+            "x86_64-linux": "d3ef64c9110e5d76a382047c4557329dbd01b01cdcab1eccf8c49b382bc4e386"
         },
-        "version": "43.8.10"
+        "version": "43.8.11"
     },
     "44": {
         "hashes": {
