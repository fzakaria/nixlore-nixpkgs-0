From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 01 Dec 2025 20:05:38 +0000
Message-ID: <466929.patch.f72708f72057@nixpkgs.nixlore.dev>
In-Reply-To: <466929@nixpkgs.nixlore.dev>
References: <466929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466929/commits/f72708f72057be3ceae32a3aac6ed68b18bd70cc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 769a050e9e0ee777908f3d7d45076dde5aba97fd)
---
 maintainers/github-teams.json | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 31b3c0ee88ca..77f68a37f2ff 100644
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
@@ -686,7 +697,8 @@
       "0x4A6F": 9675338,
       "MattSturgeon": 5046562,
       "Sereja313": 112060595,
-      "dasJ": 4971975
+      "dasJ": 4971975,
+      "dyegoaurelio": 42411160
     },
     "name": "nix-formatting"
   },
