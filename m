From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: Remove amesgen
Date: Wed, 25 Mar 2026 14:53:25 +0000
Message-ID: <503400.patch.71a4254a018b@nixpkgs.nixlore.dev>
In-Reply-To: <503400@nixpkgs.nixlore.dev>
References: <503400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503400/commits/71a4254a018b014c0f4c3b35f30c7b6ef57f7dc5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amesgen passed away in late 2025:

    https://www.tweag.io/blog/2025-12-16-in-memoriam-amesgen/

Condolences to their family and friends.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 maintainers/maintainer-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2cd35cd6768b..b1ba9331f1b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1532,13 +1532,6 @@
     github = "amerinor01";
     githubId = 22280447;
   };
-  amesgen = {
-    email = "amesgen@amesgen.de";
-    github = "amesgen";
-    githubId = 15369874;
-    name = "Alexander Esgen";
-    matrix = "@amesgen:amesgen.de";
-  };
   ametrine = {
     name = "Matilde Ametrine";
     email = "matilde@diffyq.xyz";
