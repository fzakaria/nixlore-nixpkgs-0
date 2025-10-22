From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: drop myself from ACME team
Date: Wed, 22 Oct 2025 08:09:42 +0000
Message-ID: <454479.patch.cad26e44ca96@nixpkgs.nixlore.dev>
In-Reply-To: <454479@nixpkgs.nixlore.dev>
References: <454479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454479/commits/cad26e44ca96766faf1966beec0c9acf796858d5
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been really active there for a while, and am not in the ACME
github team (anymore) either.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9708249e5fdb..036a2eba1cff 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -37,7 +37,6 @@ with lib.maintainers;
       aanderse
       arianvp
       emily
-      flokli
       m1cr0man
     ];
     scope = "Maintain ACME-related packages and modules.";
