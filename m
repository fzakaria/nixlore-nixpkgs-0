From: "bairon.dev" <hi@bairon.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add baairon
Date: Mon, 16 Nov 2026 23:51:52 +0000
Message-ID: <589239.patch.edc07ab69035@nixpkgs.nixlore.dev>
In-Reply-To: <589239@nixpkgs.nixlore.dev>
References: <589239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589239/commits/edc07ab690353c8560aae4633d946884de92c626
X-GitHub-Login: baairon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5846d471d189..8cfb72eae6f0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3215,6 +3215,12 @@
     name = "Fabian Möller";
     keys = [ { fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50"; } ];
   };
+  baairon = {
+    name = "bairon";
+    email = "hi@bairon.dev";
+    github = "baairon";
+    githubId = 97924486;
+  };
   baba = {
     name = "Baba";
     email = "babakinha@proton.me";
