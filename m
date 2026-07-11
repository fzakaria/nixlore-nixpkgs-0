From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainer-list: fix `github` & `name` for `_4evy`
Date: Sat, 11 Jul 2026 14:10:04 +0000
Message-ID: <540758.patch.5d7a5c6af56a@nixpkgs.nixlore.dev>
In-Reply-To: <540758@nixpkgs.nixlore.dev>
References: <540758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540758/commits/5d7a5c6af56a5f29ec7b3414bc4ceb63b484ac12
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 30952dd7302a..df5c3a90a274 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -257,9 +257,9 @@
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
