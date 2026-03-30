From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: fix matrix for azban
Date: Mon, 30 Mar 2026 00:01:45 +0000
Message-ID: <504846.patch.9191694d5636@nixpkgs.nixlore.dev>
In-Reply-To: <504846@nixpkgs.nixlore.dev>
References: <504846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504846/commits/9191694d5636327a4012ee9c6c88eff767cffe8a
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5180004b9172..611bab3b36c7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2809,7 +2809,7 @@
   };
   azban = {
     name = "azban";
-    matrix = "azban@matrix.org";
+    matrix = "@azban:matrix.org";
     github = "azban";
     githubId = 714931;
   };
