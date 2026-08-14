From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] maintainers: add abkein
Date: Fri, 14 Aug 2026 10:12:33 +0000
Message-ID: <552608.patch.7bf827a75fa3@nixpkgs.nixlore.dev>
In-Reply-To: <552608@nixpkgs.nixlore.dev>
References: <552608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552608/commits/7bf827a75fa38cd8ea6dd00810853c5b153574d5
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ecd5f8289fb..b49f8fd7afd0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -555,6 +555,18 @@
     githubId = 908758;
     name = "Abigail Bunyan";
   };
+  abkein = {
+    email = "rickbatra0z@gmail.com";
+    githubId = 55838194;
+    github = "abkein";
+    matrix = "@ab-kein:matrix.org";
+    name = "Ab Kein";
+    keys = [
+      {
+        fingerprint = "1702 7FA2 CDE2 89D5 D161  3C39 94A8 4F22 E630 CA42";
+      }
+    ];
+  };
   aboseley = {
     email = "adam.boseley@gmail.com";
     github = "aboseley";
