From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainer-list: add new matrix for snaki
Date: Wed, 12 Nov 2025 21:44:23 +0000
Message-ID: <461056.patch.b313fad67900@nixpkgs.nixlore.dev>
In-Reply-To: <461056@nixpkgs.nixlore.dev>
References: <461056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461056/commits/b313fad67900664be5a8b66ebf7105fb0729257b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 10263f1d9c4f..ebcca58ba977 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24399,6 +24399,7 @@
   };
   snaki = {
     email = "ek@kyouma.net";
+    matrix = "@emily:woof.rip";
     name = "emily";
     github = "snaakey";
     githubId = 38018554;
