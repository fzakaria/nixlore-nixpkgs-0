From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] maintainers: drop duplicate caniko entry (already on master)
Date: Sat, 19 Sep 2026 23:13:10 +0000
Message-ID: <565068.patch.a19916ba05af@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/a19916ba05af1d8791b38612edfea119d3a5e2db
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e1b5c741af87..45b211cbc521 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4205,12 +4205,6 @@
     githubId = 5555066;
     name = "Andrew Cann";
   };
-  caniko = {
-    email = "gpg@rotas.mozmail.com";
-    github = "caniko";
-    githubId = 29519599;
-    name = "Can H. Tartanoglu";
-  };
   cap = {
     name = "cap";
     email = "nixos_xasenw9@digitalpostkasten.de";
