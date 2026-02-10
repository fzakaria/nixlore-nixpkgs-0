From: "qskkk" <durand.romain.rd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] fix(git-fleet): add maintainer
Date: Tue, 10 Feb 2026 16:42:21 +0000
Message-ID: <489137.patch.9e4333a0acc6@nixpkgs.nixlore.dev>
In-Reply-To: <489137@nixpkgs.nixlore.dev>
References: <489137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489137/commits/9e4333a0acc6532f19fceb6fc35997bb60cf3826
X-GitHub-Login: qskkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2c1805b2bbec..3e08f793f9a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21739,6 +21739,11 @@
     github = "qrzbing";
     githubId = 23500397;
     name = "qrzbing";
+  qskkk = {
+    email = "durand.romain.rd@gmail.com";
+    github = "qskkk";
+    githubId = 32615508;
+    name = "qskkk";
   };
   quadradical = {
     email = "nixos@henryhiles.com";
