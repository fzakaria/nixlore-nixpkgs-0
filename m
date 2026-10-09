From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] electron-source.electron_42: 42.11.3 -> 42.11.4
Date: Fri, 09 Oct 2026 08:27:59 +0000
Message-ID: <572052.patch.5b4e56fef0e4@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/5b4e56fef0e40049cca82b3a0c7910295d9a2e1f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.3...v42.11.4

(cherry picked from commit 96656e96ebeec14a3e8e3f49c796e8dc686055e5)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index c56457b79d10..1ab795f86516 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-bnjzowPqh0+lbuAxxm3nFCzQ6gQtG7Qzuq03u58hs90=",
+                    "hash": "sha256-+MsmqTymYRajIWG4cIZQTj05K/CnOM+Cs4mnLPS5A2I=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.11.3"
+                    "tag": "v42.11.4"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1411,7 +1411,7 @@
         },
         "modules": "146",
         "node": "24.19.0",
-        "version": "42.11.3"
+        "version": "42.11.4"
     },
     "43": {
         "chrome": "150.0.7871.250",
