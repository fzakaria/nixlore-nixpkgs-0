From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainer-list: fix `github` & `name` for `_4evy`
Date: Sat, 11 Jul 2026 14:49:51 +0000
Message-ID: <540773.patch.3c77fedc2b35@nixpkgs.nixlore.dev>
In-Reply-To: <540773@nixpkgs.nixlore.dev>
References: <540773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540773/commits/3c77fedc2b35f50ea22ad118ff884545f4c061e9
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d7a5c6af56a5f29ec7b3414bc4ceb63b484ac12)
---
 maintainers/maintainer-list.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b077f0e247b..4e47d775b671 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -258,9 +258,9 @@
     name = "Eske Nielsen";
   };
   _4evy = {
-    name = "_4evy";
+    name = "4evy";
     email = "git@ps1.sh";
-    github = "_4evy";
+    github = "4evy";
     githubId = 57304299;
     matrix = "@donteatoreo:matrix.org";
   };
