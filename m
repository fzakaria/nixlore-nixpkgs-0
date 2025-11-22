From: "UnstoppableMango" <erik.rasmussen@unmango.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add unstoppablemango
Date: Sat, 22 Nov 2025 23:09:58 +0000
Message-ID: <464130.patch.51b1958e0f6f@nixpkgs.nixlore.dev>
In-Reply-To: <464130@nixpkgs.nixlore.dev>
References: <464130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464130/commits/51b1958e0f6f3efd2d383db2d0d0369c4b8dffa9
X-GitHub-Login: UnstoppableMango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef0630bf5779..5ca756a00ef2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27325,6 +27325,15 @@
     github = "UnsolvedCypher";
     githubId = 3170853;
   };
+  UnstoppableMango = {
+    name = "Erik Rasmussen";
+    email = "erik.rasmussen@unmango.dev";
+    github = "UnstoppableMango";
+    githubId = 20211602;
+    keys = [
+      { fingerprint = "B498 6C13 7EB1 5A0C 91FB  69FE 2642 83BB FDC4 91BC"; }
+    ];
+  };
   uralbash = {
     email = "root@uralbash.ru";
     github = "uralbash";
