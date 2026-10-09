From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/33] electron-source.electron_43: 43.6.0 -> 43.7.0
Date: Fri, 09 Oct 2026 08:27:58 +0000
Message-ID: <572052.patch.4ca9569d75a7@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/4ca9569d75a7401f5b791ea7d06801d4f9f036e4
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.6.0...v43.7.0

(cherry picked from commit 77b0757cd5853c24743c75c15e53566ecec45862)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 76e2003d314f..c56457b79d10 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1478,10 +1478,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-SLK6HCWzRGZRSkENI2lacq04E1yBxtthChsDAmAOgXg=",
+                    "hash": "sha256-6G4klPwXPZ+I9WUU9DZEoX6jwmuqI2IEE8jrqGoIDZc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.6.0"
+                    "tag": "v43.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1823,10 +1823,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-X7aZh0QOm79anmh77QRiHGRSi8TERuWnWXrcPqDYPjY=",
+                    "hash": "sha256-D0Emw+F+8fz41onhxfiCQuxEQx+4jjsT7Ym2mqrKkRI=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.20.0"
+                    "tag": "v24.21.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2840,8 +2840,8 @@
             }
         },
         "modules": "148",
-        "node": "24.20.0",
-        "version": "43.6.0"
+        "node": "24.21.0",
+        "version": "43.7.0"
     },
     "44": {
         "chrome": "152.0.7977.78",
