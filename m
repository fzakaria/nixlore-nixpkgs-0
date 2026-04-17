From: "Ralph367" <110833744+r3lphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix githubId type for maintainer r3lphi
Date: Fri, 17 Apr 2026 19:05:58 +0000
Message-ID: <510985.patch.3e9d6817b895@nixpkgs.nixlore.dev>
In-Reply-To: <510985@nixpkgs.nixlore.dev>
References: <510985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510985/commits/3e9d6817b8953044cce296109235ea95b2a42052
X-GitHub-Login: r3lphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e816f66d4210..8b8c447974ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22393,7 +22393,7 @@
     name = "Ralph El Massih";
     email = "ralphelmassih@gmail.com";
     github = "Ralph367";
-    githubId = "110833744";
+    githubId = 110833744;
   };
   r3n3gad3p3arl = {
     github = "r3n3gad3p3arl";
