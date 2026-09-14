From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/43] electron_44-bin: 44.4.2 -> 44.4.5
Date: Mon, 14 Sep 2026 14:35:38 +0000
Message-ID: <563238.patch.3bc812bad8fd@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/3bc812bad8fd6fdce1f206102463c6e6619053f8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.4.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.4.2...v44.4.5
---
 pkgs/development/tools/electron/binary/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 8355822b7079..bbd24d3b0d95 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,11 +51,11 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "52f8354eacad1dbe43ee12345b0fa9e1fc7de137f77571abbe12efbbc896aad8",
-            "aarch64-linux": "8e4db729303660d018ed7fc004b289362da83ff2ff8880bdccd3deb78a9ea1a8",
+            "aarch64-darwin": "a212eee63ba2f45fd83bd28f77a3e3313a336ad17a4c25adf617942eef5e0e2c",
+            "aarch64-linux": "3bf0acab49c4ea3c9283cdb86bf3dd7204bd52a6fba6c8ae51101bdba2adae0e",
             "headers": "07qjxn071d21rcadjsawdvq3dj8ypsbkkq0nhr8bj0k4vzxigya0",
-            "x86_64-linux": "ad71063e77da29a647f872b090478f9fa9ccffd67de7b2ae6315409cf1f13436"
+            "x86_64-linux": "04586a0ec46c3283fbdaef85530f561f71f0b5e136ad0cb9ef63683615609780"
         },
-        "version": "44.4.2"
+        "version": "44.4.5"
     }
 }
