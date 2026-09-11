From: "Hackcraft_" <hackcraft_@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add hackcraft_
Date: Fri, 11 Sep 2026 17:16:57 +0000
Message-ID: <562345.patch.19d2615d9184@nixpkgs.nixlore.dev>
In-Reply-To: <562345@nixpkgs.nixlore.dev>
References: <562345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562345/commits/19d2615d9184f282796bdd899f296899cc285892
X-GitHub-Login: realhackcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ff10f07d5cd..4ba18266f385 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11002,6 +11002,14 @@
     github = "haansn08";
     githubId = 6215916;
   };
+  hackcraft_ = {
+    name = "Hackcraft_";
+    github = "realhackcraft";
+    githubId = 65378120;
+    email = "hackcraft_@hotmail.com";
+    matrix = "@hackcraft_:matrix.org";
+    keys = [ { fingerprint = "097C C394 927D FBF9 99C3  7D62 3554 8B5F 693C 7E6B"; } ];
+  };
   hacker1024 = {
     name = "hacker1024";
     email = "hacker1024@users.sourceforge.net";
