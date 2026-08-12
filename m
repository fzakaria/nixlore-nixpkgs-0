From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: fix formatting mistake
Date: Wed, 12 Aug 2026 07:01:12 +0000
Message-ID: <551768.patch.624cb3d66271@nixpkgs.nixlore.dev>
In-Reply-To: <551768@nixpkgs.nixlore.dev>
References: <551768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551768/commits/624cb3d6627165cdc48c8ab3c4554458ccd59f1c
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a50fc3d4ebdc..e8fcb5e155dd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5283,18 +5283,18 @@
     name = "Christian Kruse";
     keys = [ { fingerprint = "BC5D 9F4E F7FB 4382 6056  E834 B8E0 F342 A99A 9D73"; } ];
   };
-  clacke = {
-    email = "claes.wallin@greatsinodevelopment.com";
-    github = "clacke";
-    githubId = 199180;
-    name = "Claes Wallin";
-  };
   cktiel = {
     email = "tiel@tuta.io";
     github = "cktiel";
     githubId = 310042450;
     name = "Artur Cierocki";
   };
+  clacke = {
+    email = "claes.wallin@greatsinodevelopment.com";
+    github = "clacke";
+    githubId = 199180;
+    name = "Claes Wallin";
+  };
   claes = {
     email = "claes.holmerson@gmail.com";
     github = "claes";
