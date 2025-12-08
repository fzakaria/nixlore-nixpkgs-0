From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add claymorwan
Date: Mon, 08 Dec 2025 14:08:23 +0000
Message-ID: <468993.patch.5afc5f2833d4@nixpkgs.nixlore.dev>
In-Reply-To: <468993@nixpkgs.nixlore.dev>
References: <468993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468993/commits/5afc5f2833d4d7e9ed519cdfb1103b16bddebb59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79cacd6be4fb3d54aea2c9a1e73bb17ccde972c3)
---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c0b2b64a0dcf..271c2b74dfc1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4920,6 +4920,15 @@
     githubId = 9336788;
     name = "Claes Hallström";
   };
+  claymorwan = {
+    name = "claymorwan";
+    github = "claymorwan";
+    githubId = 86072589;
+    email = "claymorwan@fembois.dev";
+    keys = [{
+      fingerprint = "AA7C 29C3 A26A DB2F 80E5  294D CC5E 1DF0 6FB7 8249";
+    }];
+  };
   clebs = {
     email = "borja.clemente@gmail.com";
     github = "clebs";
