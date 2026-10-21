From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop mbe
Date: Wed, 21 Oct 2026 20:41:45 +0000
Message-ID: <576996.patch.0b1f4c6fec26@nixpkgs.nixlore.dev>
In-Reply-To: <576996@nixpkgs.nixlore.dev>
References: <576996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576996/commits/0b1f4c6fec26374f11c2946c5d1fb98c598cfa71
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2016, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d4e4ca3aa64c..485033c44ab3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18761,12 +18761,6 @@
     githubId = 11701776;
     name = "Michael Barney";
   };
-  mbe = {
-    email = "brandonedens@gmail.com";
-    github = "brandonedens";
-    githubId = 396449;
-    name = "Brandon Edens";
-  };
   mbinns = {
     email = "mack@yourdata.rip";
     github = "mbinns";
