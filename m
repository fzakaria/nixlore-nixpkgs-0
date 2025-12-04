From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add claymorwan
Date: Thu, 04 Dec 2025 22:32:31 +0000
Message-ID: <467938.patch.79cacd6be4fb@nixpkgs.nixlore.dev>
In-Reply-To: <467938@nixpkgs.nixlore.dev>
References: <467938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467938/commits/79cacd6be4fb3d54aea2c9a1e73bb17ccde972c3
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9fb4f3493ab8..5d23f40286e8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4916,6 +4916,15 @@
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
