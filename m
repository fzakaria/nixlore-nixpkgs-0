From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] electron_43-bin: 43.7.9 -> 43.7.11
Date: Fri, 09 Oct 2026 08:37:47 +0000
Message-ID: <572057.patch.76666cb97fe9@nixpkgs.nixlore.dev>
In-Reply-To: <572057@nixpkgs.nixlore.dev>
References: <572057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572057/commits/76666cb97fe98dc4ea1e43b1c784298f2849f01f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.9...v43.7.11
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 64900abacfc5..d9310d7eb118 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "dcf13726bbf45646c968bb67f48d24ecfb941af1b3c01217f84edaf50fee632a",
-            "aarch64-linux": "824b2a6a45a2ce4552b178f9489328d7492273a19a1ddd82fc426ce4fe0a7f34",
-            "armv7l-linux": "3084b49222d93a0e287e61a0a8f7f4e2a59fbba5e73cf971101d88ba06d1b3ae",
-            "headers": "08ar87ji8p8a97cq43bg1bv00330vd41vm23c4i4c8jkskzk3ifs",
-            "x86_64-linux": "684c0beebab080d079c9ae26ba1f2e7af97c95e27772e8ded45ff02f25db17ec"
+            "aarch64-darwin": "e60ad7fb9c030ddfb5005a6bc54712bc78c2d3e760f7f010fa5b997e956aaefa",
+            "aarch64-linux": "79e05a363b236acc16d2fe304c0a21ea3ac48885d96b6bd572446820abe06a51",
+            "armv7l-linux": "6bd149bd01cd1b0274d16dd012b7e1c323d7108a1073c1ca12474b54bd1358c4",
+            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
+            "x86_64-linux": "37342601dc246db0269487b786856044b2476e58cdd07d00a57ac155329c5130"
         },
-        "version": "43.7.9"
+        "version": "43.7.11"
     },
     "44": {
         "hashes": {
