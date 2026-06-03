From: "AprilNEA" <github@sku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add aprilnea
Date: Wed, 03 Jun 2026 15:57:49 +0000
Message-ID: <527640.patch.866ba5293093@nixpkgs.nixlore.dev>
In-Reply-To: <527640@nixpkgs.nixlore.dev>
References: <527640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527640/commits/866ba52930934b9436d54f881846c282b85cea4d
X-GitHub-Login: AprilNEA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 292e24c778dc..efb1152098c3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2099,6 +2099,13 @@
     githubId = 914687;
     name = "Alexis Praga";
   };
+  aprilnea = {
+    name = "AprilNEA";
+    github = "AprilNEA";
+    githubId = 37977109;
+    email = "dev@aprilnea.me";
+    keys = [ { fingerprint = "9AB9 3FCB B8BA 05A2 5BCD  2F5A 831C 62E9 704C B50B"; } ];
+  };
   aprl = {
     email = "aprl@acab.dev";
     github = "aprilthepink";
