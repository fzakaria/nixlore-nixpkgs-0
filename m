From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Tue, 28 Oct 2025 16:17:36 +0000
Message-ID: <456486.patch.4bcf5148de85@nixpkgs.nixlore.dev>
In-Reply-To: <456486@nixpkgs.nixlore.dev>
References: <456486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456486/commits/4bcf5148de856e1aa18c47e6058c60dd9f02cb38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bf1e79f7dca5d9877f28aaa282ae9d3e0915910)
---
 maintainers/github-teams.json | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index b08521a210c7..e764f0cb80fe 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -211,7 +211,6 @@
       "domenkozar": 126339,
       "donn": 12652988,
       "dwt": 57199,
-      "eliandoran": 21236836,
       "emilazy": 18535642,
       "ethancedwards8": 60861925,
       "fiddlerwoaroof": 808745,
@@ -502,7 +501,7 @@
     "name": "kodi"
   },
   "kubernetes": {
-    "description": "",
+    "description": "Maintain the Kubernetes package and module",
     "id": 5536808,
     "maintainers": {
       "johanot": 998763,
@@ -514,7 +513,7 @@
     "name": "kubernetes"
   },
   "linux-kernel": {
-    "description": "",
+    "description": "Maintain the Linux kernel",
     "id": 13371617,
     "maintainers": {
       "alyssais": 2768870
@@ -912,17 +911,6 @@
     },
     "name": "SDL"
   },
-  "security": {
-    "description": "Private reports: security@nixos.org",
-    "id": 2197543,
-    "maintainers": {
-      "LeSuisse": 737767,
-      "mweinelt": 131599,
-      "risicle": 807447
-    },
-    "members": {},
-    "name": "Security"
-  },
   "static": {
     "description": "People interested in static builds (creation of `.a` files, fully static executables, etc.) and keeping them working",
     "id": 5906550,
