From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] electron-chromedriver_44: 44.11.4 -> 44.11.5
Date: Thu, 19 Nov 2026 10:54:28 +0000
Message-ID: <590350.patch.b2abebc74a36@nixpkgs.nixlore.dev>
In-Reply-To: <590350@nixpkgs.nixlore.dev>
References: <590350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590350/commits/b2abebc74a367da3ff7a6e3d1a189f8ed3d14ead
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.4...v44.11.5
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index b7ed428695c4..ef7a3612cd6f 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "48d9986b85fb254a4b8aa0055c96205774fb4a3e47ca25b24577c5373b0cec68",
-            "aarch64-linux": "2659231ed75c64b67e6b37b17098d058cae807ac8cddde36eb91492123f29325",
-            "headers": "1p19zjz2akqj8wk8jwz3vh7ll0rszvlx1n2srjznxyfkqjybm9c1",
-            "x86_64-linux": "ad945dd76f52101074e5e18a18c367fa63075b0e50d461ad300564f21fe5c9f2"
+            "aarch64-darwin": "1010089a543f7a5d73f4fb2e7c2338cbb434972ad6c1ca55723d89f7491f9bb1",
+            "aarch64-linux": "28bcb3e83239ef924d574e432ad9209814ba129bca421c7d0ddc908626448ff4",
+            "headers": "0vglfs8rjswbyl31fskf8i0m30ivfnvaq20k2gwfn008a4jnd5xs",
+            "x86_64-linux": "bfb98b69abe09bc5cf6db6d35d4380415b4328f0fef294ff526408addaf7a471"
         },
-        "version": "44.11.4"
+        "version": "44.11.5"
     },
     "45": {
         "hashes": {
