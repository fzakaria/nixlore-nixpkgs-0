From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] electron-chromedriver_44: 44.5.1 -> 44.7.0
Date: Fri, 09 Oct 2026 08:37:38 +0000
Message-ID: <572057.patch.62250d8d218d@nixpkgs.nixlore.dev>
In-Reply-To: <572057@nixpkgs.nixlore.dev>
References: <572057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572057/commits/62250d8d218d14a6df11a23df78026738c2ae92a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.5.1...v44.7.0
---
 pkgs/development/tools/electron/chromedriver/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 90ce4901b4cb..077bb464a2eb 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,11 +51,11 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "04f78defe5e9000b20d0c35e27f2fc7af37cb2b752c181f2b970883a49f66132",
-            "aarch64-linux": "42d7c9c5b338a07240c92b73afcc69ab8c241bab7bc77327415eacbfd45bdf18",
+            "aarch64-darwin": "d264af15039483fb60902d66b4af36d6b5baf19fae301aba697f187934dd0d6b",
+            "aarch64-linux": "a66b4bc8847abe26b2444c949f8d4e228b8fe685432df4af795d53841aa3d6c3",
             "headers": "07qjxn071d21rcadjsawdvq3dj8ypsbkkq0nhr8bj0k4vzxigya0",
-            "x86_64-linux": "12025ef54128a3b517a3657e63543b700df319d559f5fce0a7d5226d1fa3a166"
+            "x86_64-linux": "da91691d51888045c5cda59fd30ba2ddf4dd3761f4bc16149b89d30ec2cb4233"
         },
-        "version": "44.5.1"
+        "version": "44.7.0"
     }
 }
