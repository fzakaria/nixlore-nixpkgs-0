From: "HoneySlatt" <SavaneFofana@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers: fix syntax error in maintainer-list.nix
Date: Sat, 07 Mar 2026 18:24:38 +0000
Message-ID: <497662.patch.822e709a4d39@nixpkgs.nixlore.dev>
In-Reply-To: <497662@nixpkgs.nixlore.dev>
References: <497662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497662/commits/822e709a4d394efa09f31ab11fe4c029c596dc04
X-GitHub-Login: HoneySlatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 738cfc917708..a8654bc512c5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20181,7 +20181,6 @@
     githubId = 357005;
     name = "Marco Orovecchia";
   };
-nvim maintainers/maintainer-list.nix
   orthros = {
     github = "orthros";
     githubId = 7820716;
