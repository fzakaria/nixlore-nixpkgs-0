From: "Crispy" <junkstuff7489@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add crispyfires
Date: Thu, 02 Apr 2026 03:17:13 +0000
Message-ID: <505892.patch.ae599b7c5700@nixpkgs.nixlore.dev>
In-Reply-To: <505892@nixpkgs.nixlore.dev>
References: <505892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505892/commits/ae599b7c57002bab52dac6d59ff80d920bea8256
X-GitHub-Login: crispyfires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: add "name" field for Crispyfires

maintainers: add crispyfires

maintainers: fix github ID for crispyfires

maintainers: add crispyfires
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25a9eb1f0272..d1a6b9e3211d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5549,6 +5549,13 @@
     githubId = 1222362;
     name = "Matías Lang";
   };
+  crispyfires = {
+    email = "junkstuff7489@gmail.com";
+    name = "Crispyfires";
+    matrix = "@ithkuilthecultist:matrix.org";
+    github = "crispyfires";
+    githubId = 152764922;
+  };
   criyle = {
     email = "i+nixos@goj.ac";
     name = "Yang Gao";
