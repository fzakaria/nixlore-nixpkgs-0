From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update me-and
Date: Tue, 06 Oct 2026 09:04:02 +0000
Message-ID: <570815.patch.5a67086fdf7d@nixpkgs.nixlore.dev>
In-Reply-To: <570815@nixpkgs.nixlore.dev>
References: <570815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570815/commits/5a67086fdf7d3ce8197b39c7f08b4181d5e2aefa
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make the email address in the maintainer list match the one I'm using
  for commits.
- Add a Matrix handle now I'm at least occasionally using it.
---
 maintainers/maintainer-list.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3254c6d38d6..10897b610fc5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18683,7 +18683,8 @@
   };
   me-and = {
     name = "Adam Dinwoodie";
-    email = "nix.thunder.wayne@post.dinwoodie.org";
+    email = "adam@dinwoodie.org";
+    matrix = "@me_and:matrix.org";
     github = "me-and";
     githubId = 1397507;
   };
