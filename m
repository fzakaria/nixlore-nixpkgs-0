From: "Rahul Rameshbabu" <sergeantsagara@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: remove binary-eater
Date: Sun, 23 Aug 2026 21:21:19 +0000
Message-ID: <555861.patch.d9c369bd16d7@nixpkgs.nixlore.dev>
In-Reply-To: <555861@nixpkgs.nixlore.dev>
References: <555861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555861/commits/d9c369bd16d7b416a2d76bb08876d2c14e5c17ff
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no longer using nixpkgs nor actively participating in reviews. This is a
good opportunity for me to step aside from the gpauth and gpclient packages
since we have good maintainers for the packages.

Signed-off-by: Rahul Rameshbabu <sergeantsagara@protonmail.com>
---
 maintainers/maintainer-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 66d7f6247175..28211810b4aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3694,13 +3694,6 @@
     githubId = 185443;
     name = "Alexey Lebedeff";
   };
-  binary-eater = {
-    email = "sergeantsagara@protonmail.com";
-    github = "Binary-Eater";
-    githubId = 10691440;
-    name = "Rahul Rameshbabu";
-    keys = [ { fingerprint = "678A 8DF1 D9F2 B51B 7110  BE53 FF24 7B3E 5411 387B"; } ];
-  };
   binarycat = {
     email = "binarycat@envs.net";
     github = "lolbinarycat";
