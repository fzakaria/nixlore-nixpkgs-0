From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] maintainers: fix syntax error
Date: Tue, 15 Jul 2025 01:02:03 +0000
Message-ID: <425256.patch.6fd17cd59ca8@nixpkgs.nixlore.dev>
In-Reply-To: <425256@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256/commits/6fd17cd59ca8249bdf5766197e48001cbe5776db
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 62ad2ddb4640..e2601d0a9512 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9101,7 +9101,7 @@
   geodic = {
   	name = "geodic";
   	email = "th3geodic@proton.me";
-  	matrix = "@geodic:matrix.org"
+  	matrix = "@geodic:matrix.org";
   	github = "geodic";
   	githubId = 64704703;
   };
