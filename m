From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] electron-source.electron_43: 43.8.6 -> 43.8.7
Date: Wed, 11 Nov 2026 09:15:26 +0000
Message-ID: <586630.patch.7bdeba4fb21f@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/7bdeba4fb21f2b9bbc292c925e11a3e00b4ed5b4
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.7
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.6...v43.8.7

(cherry picked from commit 327a68f88a1b256a23992665c53c4ed7f7c478d7)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index b0573430afa0..f685a8c66b30 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -64,10 +64,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-tYRu9rtvRyUP+NtxneNQZA/VZPkM3KPP3QnNknJNnjw=",
+                    "hash": "sha256-h6Ta7HAs+50mSh8LII5Dpj3WZ5HGDYgSyMRibsqHwe4=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.6"
+                    "tag": "v43.8.7"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1444,7 +1444,7 @@
         },
         "modules": "148",
         "node": "24.22.1",
-        "version": "43.8.6"
+        "version": "43.8.7"
     },
     "44": {
         "chrome": "152.0.7977.169",
