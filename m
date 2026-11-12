From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] electron-chromedriver_45: 45.2.3 -> 45.3.1
Date: Thu, 12 Nov 2026 11:36:40 +0000
Message-ID: <587148.patch.f256092b832c@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/f256092b832c42ca245bed8e53ad8bd08d74ddc4
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.3.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.2.3...v45.3.1
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index b900caf5ef6e..cee7a474e125 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "ed92292bfb707271a97f08eb02d0be6dc9ef5b818258c748835b61e8507c151e",
-            "aarch64-linux": "3071caff462c5e74ac395cda0958caa72a298a608f07b009d3293fb13c06e589",
-            "headers": "0jpkayhvf7779fch0z85cwkpkx0x6vddbixlx6cch3xfj2xfvkqx",
-            "x86_64-linux": "1e7f0daab7475009bca51a584d2e0fdf51084076c83678636239dd01d85518a9"
+            "aarch64-darwin": "0a777f58097e0cb2ea977adff6fb739f5f3658718f09be40d3984fcbc70f63c0",
+            "aarch64-linux": "b4afff12b5612c2ec3ab46f9ccae23dfd24b341a508f74c2e7246bebbbb58da5",
+            "headers": "0lz8y3qf9yc7b0wrx2lg3mvldm7a0nsmra2x2qwk3qp1453wn37g",
+            "x86_64-linux": "73c8ee2e7dd27df15202a50b4e66579fdb47d3a8ad3509f2d79f27f0e205f682"
         },
-        "version": "45.2.3"
+        "version": "45.3.1"
     }
 }
