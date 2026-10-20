From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] electron-source.electron_42: 42.11.16 -> 42.11.18
Date: Tue, 20 Oct 2026 17:22:25 +0000
Message-ID: <576479.patch.e5a789a8c7b2@nixpkgs.nixlore.dev>
In-Reply-To: <576479@nixpkgs.nixlore.dev>
References: <576479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576479/commits/e5a789a8c7b231def448c29940935615e694a8e0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.18
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.16...v42.11.18

(cherry picked from commit c132aa9189468e2e652de785e4e0b5e5232eaf9e)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index f45762d33d38..a14c180e65dd 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-icL2WMnoN+UKhm8Z5jS7YbmHIgybszNx9EhvPd4GUTE=",
+                    "hash": "sha256-5QBlmxMu7DKPYPQxADNtjnKTxVFdXKj940Adn/sG+V4=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.11.16"
+                    "tag": "v42.11.18"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1437,7 +1437,7 @@
         },
         "modules": "146",
         "node": "24.19.0",
-        "version": "42.11.16"
+        "version": "42.11.18"
     },
     "43": {
         "chrome": "150.0.7871.250",
