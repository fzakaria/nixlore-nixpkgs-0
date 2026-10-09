From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] electron-source.electron_42: 42.11.10 -> 42.11.12
Date: Fri, 09 Oct 2026 08:28:25 +0000
Message-ID: <572052.patch.8aed61e67267@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/8aed61e6726723f46ecd0462ad6ca685e0db03ce
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.12
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.10...v42.11.12

(cherry picked from commit b4c08d66067e4cf8bf55d34b76891437d77fc8bb)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 91a1d95cb7e0..1e0e04a72b15 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-QhabuiCpDFMfcAiZN9c5MSwdGfc7/3orLVW9O7bwJ1A=",
+                    "hash": "sha256-6DljGhYdvz0QDK9F4Iz3rK76baRNnmMcOS3hBm69K+Q=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.11.10"
+                    "tag": "v42.11.12"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1437,7 +1437,7 @@
         },
         "modules": "146",
         "node": "24.19.0",
-        "version": "42.11.10"
+        "version": "42.11.12"
     },
     "43": {
         "chrome": "150.0.7871.250",
