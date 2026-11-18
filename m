From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] electron_45-bin: 45.2.3 -> 45.4.1
Date: Wed, 18 Nov 2026 14:21:59 +0000
Message-ID: <589934.patch.f0332cca992f@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/f0332cca992feabb321e7c090c72a56373d92d3f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.2.3...v45.4.1
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 09a6565d85a8..60e482014031 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -77,12 +77,12 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "4d7c429064087a47b855d9bd06c76ead4819b7f02b385de232d4a5c37ecef55f",
-            "aarch64-linux": "397c060fd9da99ab72b78787d65545b432fcadf13ef6c96658e4f525692aae0f",
-            "headers": "0jpkayhvf7779fch0z85cwkpkx0x6vddbixlx6cch3xfj2xfvkqx",
-            "x86_64-darwin": "d87323533cc8750ef177e5b48058f7a8b381f677d4e103cc63360006c08829c2",
-            "x86_64-linux": "a87fe741f6d121285117e574da6c9a2e65210d410123bbc04713b099add0263b"
+            "aarch64-darwin": "d080c3b05a01bd16137f2c12ab9ebf083c577757fe846844ba325bafa8e8bdf4",
+            "aarch64-linux": "3da04c450fa682e3b80961e92a918a1c2a1a10796527a7e63dec7b8e466b6334",
+            "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
+            "x86_64-darwin": "1c80d2ccf71b02c8fd9940fd09cafe88090a48c1bab0193c79b597b08d890e79",
+            "x86_64-linux": "e1d077c7a087d7e344350ea0c5cd2b7dc5af3d9bf7979474f38e0fc1a560b875"
         },
-        "version": "45.2.3"
+        "version": "45.4.1"
     }
 }
