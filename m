From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove ylecornec
Date: Sat, 13 Jun 2026 12:26:56 +0000
Message-ID: <531349.patch.57b40c9e4149@nixpkgs.nixlore.dev>
In-Reply-To: <531349@nixpkgs.nixlore.dev>
References: <531349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531349/commits/57b40c9e414989e27a65d10eed1edee699a02ab2
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98a3cbacd816..82fa477653b6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30519,12 +30519,6 @@
     githubId = 1742643;
     name = "Ravi Peters";
   };
-  ylecornec = {
-    email = "yves.stan.lecornec@tweag.io";
-    github = "ylecornec";
-    githubId = 5978566;
-    name = "Yves-Stan Le Cornec";
-  };
   ylh = {
     email = "nixpkgs@ylh.io";
     github = "ylh";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d48fc406b57a..e34359a8246d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -73,7 +73,6 @@ with lib.maintainers;
       olebedev
       groodt
       aherrmann
-      ylecornec
       boltzmannrain
     ];
     scope = "Bazel build tool & related tools https://bazel.build/";
