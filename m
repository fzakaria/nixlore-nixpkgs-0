From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Tue, 13 Jan 2026 10:03:24 +0000
Message-ID: <479629.patch.0f8c5b39bddd@nixpkgs.nixlore.dev>
In-Reply-To: <479629@nixpkgs.nixlore.dev>
References: <479629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479629/commits/0f8c5b39bddd791064b9fe753cfc3cb1eba7ff9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5760260d2b01146b64cfad084e5eb1d03326cfd6)
---
 maintainers/github-teams.json | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 830af73afccd..6e5336baf9cb 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -173,8 +173,8 @@
       "emilazy": 18535642
     },
     "members": {
-      "reckenrode": 7413633,
       "Samasaur1": 30577766,
+      "reckenrode": 7413633,
       "toonn": 1486805
     },
     "name": "darwin-core"
@@ -215,7 +215,6 @@
       "emilazy": 18535642,
       "ethancedwards8": 60861925,
       "fiddlerwoaroof": 808745,
-      "frogamic": 10263813,
       "gador": 1883533,
       "griff": 4368,
       "groodt": 343415,
@@ -281,9 +280,7 @@
   "documentation-team": {
     "description": "Maintain nixpkgs/NixOS documentation and tools for building it. https://nixos.org/community/teams/documentation",
     "id": 6590023,
-    "maintainers": {
-      "alejandrosame": 1078000
-    },
+    "maintainers": {},
     "members": {
       "hsjobeki": 50398876,
       "wamirez": 24505474
