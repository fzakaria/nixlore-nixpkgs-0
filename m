From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop akc
Date: Wed, 21 Oct 2026 20:43:57 +0000
Message-ID: <576999.patch.174456112392@nixpkgs.nixlore.dev>
In-Reply-To: <576999@nixpkgs.nixlore.dev>
References: <576999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576999/commits/1744561123921dc1fa8f48a8aa85b9dd0a0526b2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2017, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..2f5876542367 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1108,12 +1108,6 @@
     githubId = 5836586;
     name = "Artjom Vejsel";
   };
-  akc = {
-    email = "akc@akc.is";
-    github = "akc";
-    githubId = 1318982;
-    name = "Anders Claesson";
-  };
   akechishiro = {
     email = "akechishiro-aur+nixpkgs@lahfa.xyz";
     github = "AkechiShiro";
