From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: remove yajo as maintainer
Date: Wed, 15 Oct 2025 07:24:14 +0000
Message-ID: <452182.patch.0433c6e45c27@nixpkgs.nixlore.dev>
In-Reply-To: <452182@nixpkgs.nixlore.dev>
References: <452182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452182/commits/0433c6e45c2712b9a53412382133beb49520e78d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lately, I'm not capable of keeping up with this package. I think it's
better to resign for now.

Thanks!

(cherry picked from commit 8b238112108d8c366856434a3e617f60cd250758)
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4e04e3da174a..3e26e1bf944d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -667,7 +667,6 @@ with lib.maintainers;
       mic92
       rorosen
       wrmilling
-      yajo
     ];
     scope = "Maintain K3s package, NixOS module, NixOS tests, update script";
     shortName = "K3s";
