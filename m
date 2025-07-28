From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/systemd: add grimmauld
Date: Mon, 28 Jul 2025 19:34:21 +0000
Message-ID: <429176.patch.92bb5cb2261c@nixpkgs.nixlore.dev>
In-Reply-To: <429176@nixpkgs.nixlore.dev>
References: <429176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429176/commits/92bb5cb2261cfba09c977078e2ede7ddbf70487b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 8e1dac52dfd2..fd3302b291d1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1230,6 +1230,7 @@ with lib.maintainers;
       arianvp
       elvishjerricco
       aanderse
+      grimmauld
     ];
     githubTeams = [ "systemd" ];
     scope = "Maintain systemd for NixOS.";
