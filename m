From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/43] electron_43-bin: 43.7.0 -> 43.7.1
Date: Mon, 14 Sep 2026 14:35:18 +0000
Message-ID: <563238.patch.f2dda67e454a@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/f2dda67e454a4156c83c5cb6d8e60210587cd0ca
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.0...v43.7.1
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 4fa705de706b..54cddf736054 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "a658b04dc0ad4e9f66abb1f297678a73cd639390c4c74ba1449bc4e85d0ecebf",
-            "aarch64-linux": "54358df353b342029b573b38d4c3d31753fe9befe7db88694fc46fb20fdbb40b",
-            "armv7l-linux": "100f1d73e82e706784b18169667e180d3f62c5ef13e09d5061925bbb2e5bd266",
-            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
-            "x86_64-linux": "f304195f1c50e6e8b8ce5a6d8907105cb7d2764b25aa74a1d43f6159176a2a9b"
+            "aarch64-darwin": "1d2568dba8503f24ee123d3015f8a4cd23a8eb667911fb5dcd0a4bd2fe46706a",
+            "aarch64-linux": "9152782bad4017c5fdbcde05af53f168c19f9a723abaa3d15e8e13699170270f",
+            "armv7l-linux": "6c0280ac9674d935fa5db628d0a4f3328338b524e0ca2ffed1d328cc61b9eede",
+            "headers": "1yyscjw8pmn4lj9i9hzd3ygvmcmj9mbigkh502xgf9b93y772gf4",
+            "x86_64-linux": "9dda7370e2847be511a638d3461ccf4979cdd4d87280685241845a13d753a2df"
         },
-        "version": "43.7.0"
+        "version": "43.7.1"
     },
     "44": {
         "hashes": {
