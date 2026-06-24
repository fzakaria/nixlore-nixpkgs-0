From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers/matrix: add transcaffeine
Date: Wed, 24 Jun 2026 21:22:55 +0000
Message-ID: <535079.patch.9d6726fa7187@nixpkgs.nixlore.dev>
In-Reply-To: <535079@nixpkgs.nixlore.dev>
References: <535079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535079/commits/9d6726fa718751c361f8c3cf8595a5bbd38dab02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

She's been tirelessly keeping Synapse up-to-date and also worked quite a
lot on the Element packages, so having her officially part of this makes
sense. I confirmed with her in private that she's interested.

(cherry picked from commit a646a39bb326a34f3b5123392daed4efe0cd72af)
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 87d0899a2fb4..f5b91b12235a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -511,6 +511,7 @@ with lib.maintainers;
       dandellion
       nickcao
       teutat3s
+      transcaffeine
     ];
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
     shortName = "Matrix";
