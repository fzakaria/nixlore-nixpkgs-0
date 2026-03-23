From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers: fix matrix for azban
Date: Mon, 23 Mar 2026 15:53:06 +0000
Message-ID: <502692.patch.c2027dd51dd0@nixpkgs.nixlore.dev>
In-Reply-To: <502692@nixpkgs.nixlore.dev>
References: <502692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502692/commits/c2027dd51dd0821b512ce2236277b86360ffb5ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9191694d5636327a4012ee9c6c88eff767cffe8a)
---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bf5590658132..8ff34fe8e368 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2748,7 +2748,7 @@
   };
   azban = {
     name = "azban";
-    matrix = "azban@matrix.org";
+    matrix = "@azban:matrix.org";
     github = "azban";
     githubId = 714931;
   };
