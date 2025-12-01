From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 01 Dec 2025 20:05:53 +0000
Message-ID: <466930.patch.8570f5a48e19@nixpkgs.nixlore.dev>
In-Reply-To: <466930@nixpkgs.nixlore.dev>
References: <466930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466930/commits/8570f5a48e194841322b3e9fae239972d6fbc52b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 769a050e9e0ee777908f3d7d45076dde5aba97fd)
---
 maintainers/github-teams.json | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 6f1f1cfd796c..850ecb60f40e 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -309,8 +309,7 @@
     "description": "",
     "id": 2516946,
     "maintainers": {
-      "jian-lin": 75130626,
-      "matthewbauer": 19036
+      "jian-lin": 75130626
     },
     "members": {
       "AndersonTorres": 5954806,
@@ -347,6 +346,18 @@
     },
     "name": "exotic-platform-maintainers"
   },
+  "feel-co": {
+    "description": "Managing packages related to https://github.com/feel-co",
+    "id": 15169000,
+    "maintainers": {
+      "NotAShelf": 62766066,
+      "eclairevoyant": 848000
+    },
+    "members": {
+      "Gerg-L": 88247690
+    },
+    "name": "feel-co"
+  },
   "flutter": {
     "description": "Maintain Flutter and Dart-related packages and build tools",
     "id": 7718198,
@@ -687,7 +698,8 @@
       "0x4A6F": 9675338,
       "MattSturgeon": 5046562,
       "Sereja313": 112060595,
-      "dasJ": 4971975
+      "dasJ": 4971975,
+      "dyegoaurelio": 42411160
     },
     "name": "nix-formatting"
   },
