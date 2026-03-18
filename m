From: =?utf-8?q?Paul_T=C3=B6tterman?= <paul.totterman@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ptman
Date: Wed, 18 Mar 2026 09:30:35 +0000
Message-ID: <500975.patch.4c09a540586c@nixpkgs.nixlore.dev>
In-Reply-To: <500975@nixpkgs.nixlore.dev>
References: <500975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500975/commits/4c09a540586ce1ab110afc564bb9e8a1371b139a
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index efa1c334af24..c911678742c4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21869,6 +21869,13 @@
     githubId = 478606;
     name = "Valentin Robert";
   };
+  ptman = {
+    name = "Paul Tötterman";
+    github = "ptman";
+    githubId = 24669;
+    email = "ptman+nixpkgs@ptman.name";
+    matrix = "@ptman:kapsi.fi";
+  };
   ptrhlm = {
     email = "ptrhlm0@gmail.com";
     github = "ptrhlm";
