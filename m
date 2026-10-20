From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] electron-source.electron_43: 43.8.0 -> 43.8.1
Date: Tue, 20 Oct 2026 17:22:20 +0000
Message-ID: <576479.patch.6d1dafd6493e@nixpkgs.nixlore.dev>
In-Reply-To: <576479@nixpkgs.nixlore.dev>
References: <576479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576479/commits/6d1dafd6493e9a627ab2e6becfe22b872be5fae7
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.0...v43.8.1

(cherry picked from commit 53fa66edf2ddd99e9733427427ae03e6325dfb10)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index e241e4dc4a05..85260f9a74e7 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1504,10 +1504,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-aEfwRv96R0u1GyUz8Ttfdip90LdWY1OR9zrJv2EDNnI=",
+                    "hash": "sha256-+DQQS9WzQ6U/4XVslYfaYLP13d/ouHF6pVPLzeKcUfg=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.0"
+                    "tag": "v43.8.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2884,7 +2884,7 @@
         },
         "modules": "148",
         "node": "24.22.0",
-        "version": "43.8.0"
+        "version": "43.8.1"
     },
     "44": {
         "chrome": "152.0.7977.167",
