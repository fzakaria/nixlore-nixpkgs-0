From: "Alan Clucas" <alan@clucas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add joibel
Date: Thu, 07 May 2026 20:43:34 +0000
Message-ID: <517805.patch.61a6f7df26cc@nixpkgs.nixlore.dev>
In-Reply-To: <517805@nixpkgs.nixlore.dev>
References: <517805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517805/commits/61a6f7df26ccb9efea49a974ab56b0822ec6e696
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 85a354481d6d..0ef31e993511 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13090,6 +13090,13 @@
     githubId = 168684553;
     name = "João Marques";
   };
+  joibel = {
+    email = "alan@clucas.org";
+    github = "Joibel";
+    githubId = 1827156;
+    name = "Alan Clucas";
+    keys = [ { fingerprint = "EBE6 85B9 4904 22E1 EC94  7B17 79C7 9CBD BAF6 4C13"; } ];
+  };
   joinemm = {
     email = "joonas@rautiola.co";
     github = "joinemm";
