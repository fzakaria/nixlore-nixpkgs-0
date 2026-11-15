From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: rename shakhzodkudratov -> aeshakhzod
Date: Sun, 15 Nov 2026 04:25:44 +0000
Message-ID: <588464.patch.ebcc98cf1e4a@nixpkgs.nixlore.dev>
In-Reply-To: <588464@nixpkgs.nixlore.dev>
References: <588464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588464/commits/ebcc98cf1e4ad0a8cb8987a1da5a5596b3e26cf4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this one seperately because, unlike the other 44, there is no direct
confirmation that the new username is correct
(as opposed to the ID having been entered incorrectly originally).

I'm not too worried about that given https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2301753436, though.
---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fc0e2f21ec3b..dbe8ff680da3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27125,7 +27125,7 @@
   };
   shakhzodkudratov = {
     email = "shakhzodkudratov@gmail.com";
-    github = "shakhzodkudratov";
+    github = "aeshakhzod";
     githubId = 37299109;
     name = "Shakhzod Kudratov";
   };
