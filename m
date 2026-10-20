From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] electron-source.electron_42: 42.11.15 -> 42.11.16
Date: Tue, 20 Oct 2026 17:22:22 +0000
Message-ID: <576479.patch.050cdd7a5c07@nixpkgs.nixlore.dev>
In-Reply-To: <576479@nixpkgs.nixlore.dev>
References: <576479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576479/commits/050cdd7a5c07e7beda8b9ca3f579fa1e0c0e6071
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.16
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.15...v42.11.16

(cherry picked from commit 472bd464f7c47a1485fa623781275f8b2b1f1c0d)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 15f746e11d68..f45762d33d38 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-PbmEV+pIHtVWoCfZTPttEprOFapZEAUIg9li2Y3Abps=",
+                    "hash": "sha256-icL2WMnoN+UKhm8Z5jS7YbmHIgybszNx9EhvPd4GUTE=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.11.15"
+                    "tag": "v42.11.16"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1437,7 +1437,7 @@
         },
         "modules": "146",
         "node": "24.19.0",
-        "version": "42.11.15"
+        "version": "42.11.16"
     },
     "43": {
         "chrome": "150.0.7871.250",
