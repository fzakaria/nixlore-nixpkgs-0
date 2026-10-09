From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] electron-chromedriver_42: 42.11.10 -> 42.11.12
Date: Fri, 09 Oct 2026 08:37:34 +0000
Message-ID: <572057.patch.c8d1dfb443f4@nixpkgs.nixlore.dev>
In-Reply-To: <572057@nixpkgs.nixlore.dev>
References: <572057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572057/commits/c8d1dfb443f4c9614518cd5a9f29eb98869377d8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.12
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.10...v42.11.12
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 6ce17d2d23d9..da79f1215b00 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "e32137c5077c62bf42fbc846c8f534fef46766f84793cee2dcb794fc9d78147e",
-            "aarch64-linux": "edeeae0fbd1c8512c896a1fa1681d46929a63e0e03ab52bc47b56b1ff6328a45",
-            "armv7l-linux": "9b6d6cf1895c4539716d33d1e76ba894b52a132c69a3cb8959e26fb22b1d5783",
+            "aarch64-darwin": "d5aefe4fa2bbf1b0852edbab9b8d9b2c4fbeb4e96d81fc4524905a8250d762d3",
+            "aarch64-linux": "36f3d0bead3136242135a511a93917f0e851faf815da9e3a099b19db1f9db762",
+            "armv7l-linux": "bababcbdecc29ee6fc7e85cd0fc4d0d680eb998260a665e7a242b160f790a9fa",
             "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "ab4ee5b4a79e0162591d87ccbdc05faa91f9dc31415befdcdbb42ab7d6406973"
+            "x86_64-linux": "1bbda08beb6c34bb9b0a463cdddeb549db3b886b81bf9d8c34f3dcb51cfe25a9"
         },
-        "version": "42.11.10"
+        "version": "42.11.12"
     },
     "43": {
         "hashes": {
