From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers/matrix: add transcaffeine
Date: Wed, 24 Jun 2026 15:21:43 +0000
Message-ID: <534979.patch.a646a39bb326@nixpkgs.nixlore.dev>
In-Reply-To: <534979@nixpkgs.nixlore.dev>
References: <534979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534979/commits/a646a39bb326a34f3b5123392daed4efe0cd72af
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

She's been tirelessly keeping Synapse up-to-date and also worked quite a
lot on the Element packages, so having her officially part of this makes
sense. I confirmed with her in private that she's interested.
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1480b3733b92..b9a161f95456 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -510,6 +510,7 @@ with lib.maintainers;
       dandellion
       nickcao
       teutat3s
+      transcaffeine
     ];
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
     shortName = "Matrix";
