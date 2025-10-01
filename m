From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: remove yajo as maintainer
Date: Wed, 01 Oct 2025 12:41:48 +0000
Message-ID: <447723.patch.8b238112108d@nixpkgs.nixlore.dev>
In-Reply-To: <447723@nixpkgs.nixlore.dev>
References: <447723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447723/commits/8b238112108d8c366856434a3e617f60cd250758
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lately, I'm not capable of keeping up with this package. I think it's
better to resign for now.

Thanks!
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4091318ce1ff..29938829e244 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -672,7 +672,6 @@ with lib.maintainers;
       mic92
       rorosen
       wrmilling
-      yajo
     ];
     scope = "Maintain K3s package, NixOS module, NixOS tests, update script";
     shortName = "K3s";
