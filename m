From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix githubId format for maintainer Reylak
Date: Sun, 26 Oct 2025 22:55:45 +0000
Message-ID: <456028.patch.48571c9dc126@nixpkgs.nixlore.dev>
In-Reply-To: <456028@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028/commits/48571c9dc126b3a1d270782ff4eed71c05adc039
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e2c72a07f8fc..751c220d879f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29220,7 +29220,7 @@
     name = "El Reylak";
     email = "ANGULO18112008@gmail.com";
     github = "Reylak-dev";
-    githubId = "178049808";
+    githubId = 178049808;
   };
   # keep-sorted end
 }
