From: "b12f" <git@benjaminbaedorf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add b12f
Date: Sat, 04 Oct 2025 20:33:14 +0000
Message-ID: <448618.patch.2ba66cb037d5@nixpkgs.nixlore.dev>
In-Reply-To: <448618@nixpkgs.nixlore.dev>
References: <448618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448618/commits/2ba66cb037d545a2a41c976bc1979e4c258cdd16
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e22f136b52fd..a21e39f75b50 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2723,6 +2723,14 @@
     githubId = 2998834;
     name = "Bruno Rodrigues";
   };
+  b12f = {
+    email = "nixpkgs@benjaminbaedorf.eu";
+    matrix = "@b12f:pub.solar";
+    github = "b12f";
+    githubId = 11312895;
+    name = "b12f";
+    keys = [ { fingerprint = "FC62 3BBC BD26 04D5 CC9D 90BA E77B 0AAA F0D9 B76B"; } ];
+  };
   b4dm4n = {
     email = "fabianm88@gmail.com";
     github = "B4dM4n";
