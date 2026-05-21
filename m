From: "root" <root@rustfs-test1.gpiuqqf1yoaupedhwcsrj2wqch.fx.internal.cloudapp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add yourGithubName
Date: Thu, 21 May 2026 11:40:51 +0000
Message-ID: <522627.patch.908290806e06@nixpkgs.nixlore.dev>
In-Reply-To: <522627@nixpkgs.nixlore.dev>
References: <522627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522627/commits/908290806e06736dc7954b8fb8bca22ef2530031
X-GitHub-Login: majinghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 02261c22f6e4..22bd0020eb06 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16672,6 +16672,12 @@
     githubId = 963511;
     name = "Majiir Paktu";
   };
+  majinghe = {
+    email = "devops008@sina.com";
+    github = "majinghe";
+    githubId = 42570491;
+    name = "Jinghe Ma";
+  };
   makefu = {
     email = "makefu@syntax-fehler.de";
     github = "makefu";
@@ -30802,7 +30808,7 @@
     matrix = "@zeri:matrix.org";
     github = "zeri42";
     githubId = 68825133;
-  };
+ };
   zerodya = {
     name = "Nicola";
     email = "nicola.pagliuca@pm.me";
