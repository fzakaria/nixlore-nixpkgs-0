From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anubis: remove defelo from maintainers
Date: Wed, 25 Nov 2026 09:11:57 +0000
Message-ID: <592952.patch.d78a45d6a04f@nixpkgs.nixlore.dev>
In-Reply-To: <592952@nixpkgs.nixlore.dev>
References: <592952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592952/commits/d78a45d6a04f619daa45e313d3697eec078ff7f6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anubis/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 4ba25b51980b..b2e54d5baab3 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -111,7 +111,6 @@ buildGo127Module (finalAttrs: {
       knightpp
       soopyc
       ryand56
-      defelo
     ];
     mainProgram = "anubis";
   };
