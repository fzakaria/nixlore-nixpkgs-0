From: "huanghunr" <huanghunr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers: format maintainer-list.nix
Date: Tue, 17 Mar 2026 11:11:10 +0000
Message-ID: <500699.patch.b35574756a5e@nixpkgs.nixlore.dev>
In-Reply-To: <500699@nixpkgs.nixlore.dev>
References: <500699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500699/commits/b35574756a5e3e2f3ff90755c518451da574e4c7
X-GitHub-Login: huanghunr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0e63861b98c6..3d32ddd3b704 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10897,6 +10897,12 @@
     githubId = 60099368;
     name = "Rafael Kienitz";
   };
+  huanghunr = {
+    email = "huanghunr@outlook.com";
+    github = "huanghunr";
+    githubId = 160948982;
+    name = "huanghunr";
+  };
   huantian = {
     name = "David Li";
     email = "davidtianli@gmail.com";
@@ -30397,11 +30403,5 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
-  huanghunr = {
-    email = "huanghunr@outlook.com";
-    github = "huanghunr";
-    githubId = 160948982;
-    name = "huanghunr";
-  };
   # keep-sorted end
 }
