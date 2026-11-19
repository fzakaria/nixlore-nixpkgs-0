From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] electron_44-bin: 44.11.4 -> 44.11.5
Date: Thu, 19 Nov 2026 10:54:27 +0000
Message-ID: <590350.patch.da56401ad28a@nixpkgs.nixlore.dev>
In-Reply-To: <590350@nixpkgs.nixlore.dev>
References: <590350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590350/commits/da56401ad28a47b42d513da77c7d89dcde49215b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.4...v44.11.5
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index d337ec460bcc..ec24ec3d9166 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "ddc6e4f7934fa784f1587b1fb0c91d099270b0188ee35c9480723482e810138f",
-            "aarch64-linux": "3a498b5741b995eb4a239582ee49bca743082cf1d13f6f9c26bca3ad8fa6d14a",
-            "headers": "1p19zjz2akqj8wk8jwz3vh7ll0rszvlx1n2srjznxyfkqjybm9c1",
-            "x86_64-linux": "0b4cf0c40d985d7205a3734103ba708b57a6c6321e7f9e15ce3ce326c8c864e6"
+            "aarch64-darwin": "0bed9868a3074ec80af72d15c022a17e74aec52bd7057d207f33d48a6bf0f43b",
+            "aarch64-linux": "0bf637f2cecbd000a158d25b956b7982e30fd720a7537084f024a1a367f6cb11",
+            "headers": "0vglfs8rjswbyl31fskf8i0m30ivfnvaq20k2gwfn008a4jnd5xs",
+            "x86_64-linux": "765b846228245704d7796aaa8621b753cc5bbb9aec8d7ccd32c5fc268aa0348a"
         },
-        "version": "44.11.4"
+        "version": "44.11.5"
     },
     "45": {
         "hashes": {
