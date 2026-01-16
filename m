From: "Uros Karic" <dot.kadza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: fix alphabetical order (case-insensitive)
Date: Fri, 16 Jan 2026 18:14:33 +0000
Message-ID: <480771.patch.c8ad582b16cb@nixpkgs.nixlore.dev>
In-Reply-To: <480771@nixpkgs.nixlore.dev>
References: <480771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480771/commits/c8ad582b16cbb717537f6058b03be3bbe8485235
X-GitHub-Login: djedlajn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33c7fd5b7a4c..23b9ebe6b83d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6785,18 +6785,18 @@
     githubId = 4218822;
     name = "djds";
   };
-  djedlajn = {
-    email = "hi@uros.dev";
-    github = "djedlajn";
-    githubId = 9012882;
-    name = "Uros Karic";
-  };
   Dje4321 = {
     email = "dje4321@gmail.com";
     github = "dje4321";
     githubId = 10913120;
     name = "Dje4321";
   };
+  djedlajn = {
+    email = "hi@uros.dev";
+    github = "djedlajn";
+    githubId = 9012882;
+    name = "Uros Karic";
+  };
   djwf = {
     email = "dave@weller-fahy.com";
     github = "djwf";
