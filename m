From: "Josh Guyette" <brainwires.net@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add nightness
Date: Mon, 07 Dec 2026 17:32:21 +0000
Message-ID: <598840.patch.d8c9c67454b9@nixpkgs.nixlore.dev>
In-Reply-To: <598840@nixpkgs.nixlore.dev>
References: <598840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598840/commits/d8c9c67454b96cea66fb8a5426a0a07b3f90e5e2
X-GitHub-Login: nightness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3db446864cc3..e704e6010cda 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21663,6 +21663,11 @@
     githubId = 486025;
     name = "Danny Solivan";
   };
+  nightness = {
+    name = "Josh Guyette";
+    github = "nightness";
+    githubId = 28668902;
+  };
   nikhilmaddirala = {
     name = "Nikhil Maddirala";
     github = "nikhilmaddirala";
