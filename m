From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] electron-chromedriver_44: 44.11.5 -> 44.11.6
Date: Fri, 27 Nov 2026 09:30:33 +0000
Message-ID: <594040.patch.cb3cb449bad7@nixpkgs.nixlore.dev>
In-Reply-To: <594040@nixpkgs.nixlore.dev>
References: <594040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594040/commits/cb3cb449bad7ef0d1cc351e255fc4beee8c6099f
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.6
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.5...v44.11.6
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 913b6ebec1bc..b7ceec2c5e5e 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "1010089a543f7a5d73f4fb2e7c2338cbb434972ad6c1ca55723d89f7491f9bb1",
-            "aarch64-linux": "28bcb3e83239ef924d574e432ad9209814ba129bca421c7d0ddc908626448ff4",
-            "headers": "0vglfs8rjswbyl31fskf8i0m30ivfnvaq20k2gwfn008a4jnd5xs",
-            "x86_64-linux": "bfb98b69abe09bc5cf6db6d35d4380415b4328f0fef294ff526408addaf7a471"
+            "aarch64-darwin": "4feabf64b39ab256c027d4420d8c363bcc062285dab4f3631f5b16be3eeb7755",
+            "aarch64-linux": "6e721b56a27727ae58c23e773d0c07a009d61f3b62fab0dbf5e293f032d8af36",
+            "headers": "1p19zjz2akqj8wk8jwz3vh7ll0rszvlx1n2srjznxyfkqjybm9c1",
+            "x86_64-linux": "5038bd557a7110059eb5ba8b5c431aa069b9f9561b70502d18fb53f93868969a"
         },
-        "version": "44.11.5"
+        "version": "44.11.6"
     },
     "45": {
         "hashes": {
