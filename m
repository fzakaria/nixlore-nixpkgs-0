From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] electron-chromedriver_45: 45.2.1 -> 45.2.3
Date: Sun, 01 Nov 2026 20:44:01 +0000
Message-ID: <581928.patch.0f3896f4dea3@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/0f3896f4dea3a77253b26d323c3dcb59d4b0dd17
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.2.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.2.1...v45.2.3
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 01984a8d14c3..c687e1bf885e 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "cbea9e3abfc448c464a3c58321086b98052c9db609904910d4c59ad2c5b07d7d",
-            "aarch64-linux": "bf19f55bbc080aed060f6d160878cf753fbc762dae124482da1722dec97d58db",
-            "headers": "09p97lcjgcdlb71q3b6vmhx9xb8m2wpxhw77pinarjprkrgbldli",
-            "x86_64-linux": "3ebbeac302674e22919589b77643f6873d066ac169c7205593131ebd75244659"
+            "aarch64-darwin": "ed92292bfb707271a97f08eb02d0be6dc9ef5b818258c748835b61e8507c151e",
+            "aarch64-linux": "3071caff462c5e74ac395cda0958caa72a298a608f07b009d3293fb13c06e589",
+            "headers": "0jpkayhvf7779fch0z85cwkpkx0x6vddbixlx6cch3xfj2xfvkqx",
+            "x86_64-linux": "1e7f0daab7475009bca51a584d2e0fdf51084076c83678636239dd01d85518a9"
         },
-        "version": "45.2.1"
+        "version": "45.2.3"
     }
 }
