From: "Jose Storopoli" <jose@storopoli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meta: add storopoli to maintainers
Date: Sun, 28 Sep 2025 23:57:11 +0000
Message-ID: <447029.patch.793ee8bafd25@nixpkgs.nixlore.dev>
In-Reply-To: <447029@nixpkgs.nixlore.dev>
References: <447029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447029/commits/793ee8bafd25c630105119fba52fc8086c1540fe
X-GitHub-Login: storopoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23700f6ede6e..eaa7498ad302 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24755,6 +24755,14 @@
     githubId = 1694705;
     name = "Sam Stites";
   };
+  storopoli = {
+    email = "jose@storopoli.com";
+    github = "storopoli";
+    githubId = 43353831;
+    name = "Jose Storopoli";
+    keys = [ { fingerprint = "B8C0 1A87 C046 33C9 F6CD  0DA2 1BD3 8BE8 D065 3A7A"; } ];
+    matrix = "@jose:storopoli.com";
+  };
   strager = {
     email = "strager.nds@gmail.com";
     github = "strager";
