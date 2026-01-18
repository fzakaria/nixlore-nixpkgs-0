From: "Niklas Thorild" <niklas@thorild.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add niklasthorild
Date: Sun, 18 Jan 2026 15:28:22 +0000
Message-ID: <481347.patch.569cdcf688cc@nixpkgs.nixlore.dev>
In-Reply-To: <481347@nixpkgs.nixlore.dev>
References: <481347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481347/commits/569cdcf688cc7d1ac053a4c1b98ef93f4f2981b4
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0939d2543903..73cbca8ad11a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18804,6 +18804,13 @@
     github = "niklaskorz";
     githubId = 590517;
   };
+  niklasthorild = {
+    name = "Niklas Thorild";
+    email = "niklas@thorild.se";
+    github = "niklasthorild";
+    githubId = 224864856;
+    keys = [ { fingerprint = "D116 2896 7DD7 4341 DF3C  AB2D 285C 222F EC9C 0336"; } ];
+  };
   NiklasVousten = {
     name = "Niklas Vousten";
     email = "nixpkgs@vousten.dev";
