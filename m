From: "Niklas Thorild" <niklas@thorild.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add niklasthorild
Date: Tue, 16 Sep 2025 13:45:08 +0000
Message-ID: <443439.patch.522768e1d01e@nixpkgs.nixlore.dev>
In-Reply-To: <443439@nixpkgs.nixlore.dev>
References: <443439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443439/commits/522768e1d01ec92c9475fd86d7fe9dd4db7d9ad3
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 13942931a005..b33ffa5a6827 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18361,6 +18361,13 @@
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
