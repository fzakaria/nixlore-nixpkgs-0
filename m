From: "Jordan Steinke" <jordan@steinke.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui-beta: 8.11.10-32.BETA -> 8.11.12-26.BETA
Date: Tue, 23 Sep 2025 19:00:47 +0000
Message-ID: <445614.patch.e552ef3a6b7a@nixpkgs.nixlore.dev>
In-Reply-To: <445614@nixpkgs.nixlore.dev>
References: <445614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445614/commits/e552ef3a6b7a94d6f726504653d6ba2d3b24dadd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/sources.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 7ed36c3def36..68df9b533b2a 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -29,28 +29,28 @@
   },
   "beta": {
     "linux": {
-      "version": "8.11.8-42.BETA",
+      "version": "8.11.12-26.BETA",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/linux/tar/beta/x86_64/1password-8.11.8-42.BETA.x64.tar.gz",
-          "hash": "sha256-wyKFbvxUOjVakizHmmVTsgZQyZqa7/Xmc4P3rDU5cH0="
+          "url": "https://downloads.1password.com/linux/tar/beta/x86_64/1password-8.11.12-26.BETA.x64.tar.gz",
+          "hash": "sha256-1i8DqaNSsWj2dIVKOrRH07OjqeunZ/y12m01gJwuQZA="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/linux/tar/beta/aarch64/1password-8.11.8-42.BETA.arm64.tar.gz",
-          "hash": "sha256-/SPlLEQ744S4KwOmJVfq+lFmupozI80cHfZWi82JPOA="
+          "url": "https://downloads.1password.com/linux/tar/beta/aarch64/1password-8.11.12-26.BETA.arm64.tar.gz",
+          "hash": "sha256-0naWYmWKqTgiYbEO8aSXMJTLGTLlRBgvrGxWIyTrZtE="
         }
       }
     },
     "darwin": {
-      "version": "8.11.10-32.BETA",
+      "version": "8.11.12-26.BETA",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.11.10-32.BETA-x86_64.zip",
-          "hash": "sha256-37xj7rcVtK3L7ffCFjqtUhc/AdXR94w+/qoMdy1jwcg="
+          "url": "https://downloads.1password.com/mac/1Password-8.11.12-26.BETA-x86_64.zip",
+          "hash": "sha256-0zv4U4x4dxdrsjthHrXszL5JGpe//xVsqE+VCXD1F4U="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.11.10-32.BETA-aarch64.zip",
-          "hash": "sha256-qwybvd63y9At51W7BvZyk/XZ9cjWn6/oLKiytBN/Hqg="
+          "url": "https://downloads.1password.com/mac/1Password-8.11.12-26.BETA-aarch64.zip",
+          "hash": "sha256-0/ZDkeyGcnA7P41FLYk4xNLdG89Y2BWDhApNSaYcKg8="
         }
       }
     }
