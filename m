From: "Nina Fromm" <nina.fromm@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: add e1mo to cyberus team
Date: Tue, 21 Oct 2025 09:46:25 +0000
Message-ID: <454149.patch.9a940ebc36e5@nixpkgs.nixlore.dev>
In-Reply-To: <454149@nixpkgs.nixlore.dev>
References: <454149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454149/commits/9a940ebc36e573c11236836bbdebb23b96b65437
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9708249e5fdb..7b064b84501b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -309,6 +309,7 @@ with lib.maintainers;
       xanderio
       blitz
       snu
+      e1mo
     ];
     scope = "Team for Cyberus Technology employees who collectively maintain packages.";
     shortName = "Cyberus Technology employees";
