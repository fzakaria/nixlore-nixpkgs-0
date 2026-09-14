From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/43] electron-chromedriver_44: 44.4.2 -> 44.4.5
Date: Mon, 14 Sep 2026 14:35:39 +0000
Message-ID: <563238.patch.c3989de884ac@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/c3989de884acaf55f37191238f8e46bfe0af43ac
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.4.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.4.2...v44.4.5
---
 pkgs/development/tools/electron/chromedriver/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 531862942889..f99a058b2ad5 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,11 +51,11 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "8f1bef56d041c0d6fce1da28f5fa1d0db30b3d663e6abd0abe4e45bfb8fa323c",
-            "aarch64-linux": "a99a4eea47b409864aa6524e290b56f93842822f819133d02a39fda07b5f07c5",
+            "aarch64-darwin": "10038b70d57d30576c5a4efdf1664ad167d139f1094b637ec9b44b2ac606c3ea",
+            "aarch64-linux": "10f4f429d85523b93f63b895f44f23b5d862d7a2fdbb8d5efe364fdca8323c4f",
             "headers": "07qjxn071d21rcadjsawdvq3dj8ypsbkkq0nhr8bj0k4vzxigya0",
-            "x86_64-linux": "c713763f9bf5cf5d6e733ba0f0863c7196c4561a76a0fab6f5c8a86f6e51c405"
+            "x86_64-linux": "705c092c808456011e5ba3ceeab256c664dd1aff40cf93780e376234b17d317f"
         },
-        "version": "44.4.2"
+        "version": "44.4.5"
     }
 }
