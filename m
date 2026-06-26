From: "Nicholas Sidwell" <nicholas@sidwell.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add euphemism
Date: Fri, 26 Jun 2026 20:30:56 +0000
Message-ID: <535802.patch.dfd7419cf6c5@nixpkgs.nixlore.dev>
In-Reply-To: <535802@nixpkgs.nixlore.dev>
References: <535802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535802/commits/dfd7419cf6c593d877202de10adf49b7ed41cfcc
X-GitHub-Login: euphemism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index afcc1774d0dd..3d5785271041 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8467,6 +8467,12 @@
     github = "eum3l";
     name = "Emil";
   };
+  euphemism = {
+    email = "nixpkgs@sidwell.dev";
+    github = "euphemism";
+    githubId = 1179754;
+    name = "Nicholas Sidwell";
+  };
   eureka-cpu = {
     email = "github.eureka@gmail.com";
     github = "eureka-cpu";
