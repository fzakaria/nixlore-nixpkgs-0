From: =?utf-8?q?=E7=81=AF=E7=81=AF=E7=90=86=E7=90=86?= <76834320+akrine346b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers: update maintainer-list.nix
Date: Sun, 25 Oct 2026 07:51:21 +0000
Message-ID: <578655.patch.b9713786c4b3@nixpkgs.nixlore.dev>
In-Reply-To: <578655@nixpkgs.nixlore.dev>
References: <578655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578655/commits/b9713786c4b3607939a43efa3986dcc5ef603b5c
X-GitHub-Login: akrine346b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aa53959924da..2dabc35baf20 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1170,6 +1170,12 @@
     github = "akotro";
     githubId = 20772540;
   };
+  akrine346b = {
+    email = "akrine346b";
+    github = "akrine346b";
+    githubId = 76834320;
+    name = "Light Theory";
+  };
   akru = {
     email = "mail@akru.me";
     github = "akru";
@@ -33358,11 +33364,5 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
-  akrine346b = {
-    email = "akrine346b";
-    github = "akrine346b";
-    githubId = 76834320;
-    name = "Light Theory";
-  };
   # keep-sorted end
 }
